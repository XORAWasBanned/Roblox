-- Path: Workspace.Model.TK's Vision GT.A-Chassis Tune.A-Chassis Interface.Drive
-- https://lua.expert

script.Parent:WaitForChild("Car")
script.Parent:WaitForChild("IsOn")
script.Parent:WaitForChild("ControlsOpen")
script.Parent:WaitForChild("Values")

local Mouse = game.Players.LocalPlayer:GetMouse()
local UserInputService = game:GetService("UserInputService")
local CurrentCamera = workspace.CurrentCamera
local Value = script.Parent.Car.Value
local v1 = require(Value["A-Chassis Tune"])
local v2 = v1.AutoStart

if v1.AutoStart then
    script.Parent.IsOn.Value = true
end

local n1 = 0
local n2 = 0
local n3 = 0
local n4 = 0
local v3 = true
local v4 = false
local n5 = 0
local n6 = 0
local n7 = 0
local n8 = 0
local v5 = v1.TransModes[1]
local v6 = false
local v7 = false
local v8 = false
local v9 = false
local v10 = true
local v11 = false
local v12 = tick()
local v13 = false
local v14 = false

Value.DriveSeat.ChildRemoved:connect(function(p1) -- line: 56
    if p1.Name == "SeatWeld" and p1:IsA("Weld") then
        script.Parent:Destroy()
    end
end)

local Controls = v1.Controls
local Folder = Instance.new("Folder", script.Parent)

Folder.Name = "Controls"

for v15, v16 in pairs(Controls) do
    local StringValue = Instance.new("StringValue", Folder)

    StringValue.Name = v15
    StringValue.Value = v16.Name
    StringValue.Changed:connect(function() -- line: 70
        -- upvalues: Controls (copy), StringValue (copy), v15 (copy)
        if v15 == "MouseThrottle" or v15 == "MouseBrake" then
            Controls[v15] = Enum.UserInputType[StringValue.Value]
        else
            Controls[v15] = Enum.KeyCode[StringValue.Value]
        end
    end)
end

local Peripherals = v1.Peripherals

for v17, v18 in pairs(Peripherals) do
    local IntValue = Instance.new("IntValue", Folder)

    IntValue.Name = v17
    IntValue.Value = v18
    IntValue.Changed:connect(function() -- line: 84
        -- upvalues: Peripherals (copy), IntValue (copy), v17 (copy)
        IntValue.Value = math.min(100, (math.max(0, IntValue.Value)))
        Peripherals[v17] = IntValue.Value
    end)
end

function DealWithInput(p2, _) -- line: 90
    -- upvalues: UserInputService (copy), Value (copy), v1 (copy), v2 (ref), n1 (ref), n3 (ref), n4 (ref), v3 (ref), v4 (ref), n8 (ref), v5 (ref), v6 (ref), v7 (ref), v8 (ref), v9 (ref), v10 (ref), v14 (ref), Controls (copy)
    if UserInputService:GetFocusedTextBox() ~= nil or v14 then
        n3 = v1.IdleThrottle
        n1 = 0
        n4 = 0

        if n8 ~= 0 then
            v3 = true
        end
    else
        local v20 = if not v2 then false elseif p2.KeyCode == Controls.ContlrShiftDown or v6 and p2.KeyCode == Controls.MouseShiftDown then v5 == "Manual" and not v3 and p2.UserInputState == Enum.UserInputState.Begin else not v6 and p2.KeyCode == Controls.ShiftDown and v5 == "Manual" and not v3 and p2.UserInputState == Enum.UserInputState.Begin

        if v20 then
            if n8 == 0 and (v5 == "Auto" or not v4) then
                v3 = true
            end

            n8 = math.max(n8 - 1, -1)
        else
            local v25 = if not v2 then false elseif p2.KeyCode == Controls.ContlrShiftUp or v6 and p2.KeyCode == Controls.MouseShiftUp then v5 == "Manual" and not v3 and p2.UserInputState == Enum.UserInputState.Begin else not v6 and p2.KeyCode == Controls.ShiftUp and v5 == "Manual" and not v3 and p2.UserInputState == Enum.UserInputState.Begin

            if v25 then
                if n8 == 0 and (v5 == "Auto" or not v4) then
                    v3 = true
                end

                n8 = math.min(n8 + 1, #v1.Ratios - 2)
            else
                local v31 = if not v2 then false elseif p2.KeyCode == Controls.ContlrClutch or v6 and p2.KeyCode == Controls.MouseClutch then v5 == "Manual" else not v6 and p2.KeyCode == Controls.Clutch and v5 == "Manual"

                if v31 then
                    if p2.UserInputState == Enum.UserInputState.Begin then
                        v3 = false
                        v4 = true
                    elseif p2.UserInputState == Enum.UserInputState.End then
                        v3 = true
                        v4 = false
                    end
                elseif (not v2 or p2.KeyCode ~= Controls.ContlrPBrake) and (not v6 or p2.KeyCode ~= Controls.MousePBrake) and (v6 or p2.KeyCode ~= Controls.PBrake) then
                    if (p2.KeyCode == Controls.ContlrToggleTMode or p2.KeyCode == Controls.ToggleTransMode) and p2.UserInputState == Enum.UserInputState.Begin then
                        local n9 = 1

                        for v35, v36 in pairs(v1.TransModes) do
                            if v36 == v5 then
                                n9 = v35
                                break
                            end
                        end

                        local v37 = n9 + 1

                        if #v1.TransModes < v37 then
                            v37 = 1
                        end

                        v5 = v1.TransModes[v37]
                    else
                        local v38 = if not v2 or v6 then p2.UserInputType == Controls.MouseThrottle and not not v6 else p2.KeyCode == Controls.Throttle or p2.KeyCode == Controls.Throttle2 or p2.UserInputType == Controls.MouseThrottle and not not v6

                        if v38 then
                            n3 = if p2.UserInputState == Enum.UserInputState.Begin then 1 else v1.IdleThrottle
                        else
                            local v42 = if v6 then p2.UserInputType ~= Controls.MouseBrake or not v6 else p2.KeyCode ~= Controls.Brake and p2.KeyCode ~= Controls.Brake2 and (p2.UserInputType ~= Controls.MouseBrake or not v6)

                            if v42 then
                                if not v6 and (p2.KeyCode == Controls.SteerLeft or p2.KeyCode == Controls.SteerLeft2) then
                                    if p2.UserInputState == Enum.UserInputState.Begin then
                                        n1 = -1
                                        v7 = true
                                    else
                                        n1 = if v8 then 1 else 0
                                        v7 = false
                                    end
                                elseif not v6 and (p2.KeyCode == Controls.SteerRight or p2.KeyCode == Controls.SteerRight2) then
                                    if p2.UserInputState == Enum.UserInputState.Begin then
                                        n1 = 1
                                        v8 = true
                                    else
                                        n1 = if v7 then -1 else 0
                                        v8 = false
                                    end
                                elseif p2.KeyCode == Controls.ToggleMouseDrive then
                                    if p2.UserInputState == Enum.UserInputState.End then
                                        v6 = not v6
                                        n3 = v1.IdleThrottle
                                        n4 = 0
                                        n1 = 0
                                        v3 = true
                                    end
                                elseif not ((not v2 or p2.KeyCode ~= Controls.ToggleTCS) and p2.KeyCode ~= Controls.ContlrToggleTCS) and p2.UserInputState == Enum.UserInputState.End then
                                    v10 = not v10
                                end
                            else
                                n4 = if p2.UserInputState == Enum.UserInputState.Begin then 1 else 0
                            end
                        end
                    end
                elseif p2.UserInputState == Enum.UserInputState.Begin then
                    v9 = not v9
                elseif p2.UserInputState == Enum.UserInputState.End and Value.DriveSeat.Velocity.Magnitude > 5 then
                    v9 = false
                end
            end
        end

        if p2.UserInputType.Name:find("Gamepad") then
            if p2.KeyCode == Controls.ContlrSteer then
                if p2.Position.X >= 0 then
                    local v46 = math.min(0.99, v1.Peripherals.ControlRDZone / 100)

                    n1 = if v46 < math.abs(p2.Position.X) then (p2.Position.X - v46) / (1 - v46) else 0
                else
                    local v48 = math.min(0.99, v1.Peripherals.ControlLDZone / 100)

                    n1 = if v48 < math.abs(p2.Position.X) then (p2.Position.X + v48) / (1 - v48) else 0
                end
            elseif v2 and p2.KeyCode == Controls.ContlrThrottle then
                n3 = math.max(v1.IdleThrottle, p2.Position.Z)
            elseif p2.KeyCode == Controls.ContlrBrake then
                n4 = p2.Position.Z
            end
        end
    end
end

UserInputService.InputBegan:connect(DealWithInput)
UserInputService.InputChanged:connect(DealWithInput)
UserInputService.InputEnded:connect(DealWithInput)

local n10 = 0
local t1 = {}

if v1.Config == "FWD" or v1.Config == "AWD" then
    for _, child in pairs(Value.Wheels:GetChildren()) do
        if child.Name == "FL" or child.Name == "FR" or child.Name == "F" then
            table.insert(t1, child)
        end
    end
end

if v1.Config == "RWD" or v1.Config == "AWD" then
    for _, child in pairs(Value.Wheels:GetChildren()) do
        if child.Name == "RL" or child.Name == "RR" or child.Name == "R" then
            table.insert(t1, child)
        end
    end
end

local n11 = 0

for _, v49 in pairs(t1) do
    if n11 < v49.Size.x then
        local x = v49.Size.x

        n11 = x
        n10 = x
    end
end

game:GetService("RunService").RenderStepped:connect(function() -- line: 228
    -- upvalues: CurrentCamera (copy), Value (copy), v6 (ref)
    if v6 then
        CurrentCamera.CameraType = Enum.CameraType.Scriptable

        local v51 = math.min(1, Value.DriveSeat.Velocity.Magnitude / 500)
        local v53 = Value.DriveSeat.Position + Vector3.new(0, v51 * 2 + 8, 0) - Value.DriveSeat.CFrame.lookVector * 17 + Value.DriveSeat.Velocity.Unit * -7 * v51

        CurrentCamera.CoordinateFrame = CFrame.new(v53, Value.DriveSeat.Position)
    elseif CurrentCamera.CameraType ~= Enum.CameraType.Custom then
        CurrentCamera.CameraType = Enum.CameraType.Custom
    end
end)

function Steering() -- line: 240
    -- upvalues: Mouse (copy), Value (copy), v1 (copy), n1 (ref), n2 (ref), v6 (ref)
    if v6 then
        local v55 = math.max(1, Mouse.ViewSizeX * v1.Peripherals.MSteerWidth / 200)
        local v56 = v1.Peripherals.MSteerDZone / 100
        local v57 = (Mouse.X - Mouse.ViewSizeX / 2) / v55

        n1 = if math.abs(v57) <= v56 then 0 else (math.max(math.min(math.abs(v57) - v56, 1 - v56), 0) / (1 - v56)) ^ v1.MSteerExp * (v57 / math.abs(v57))
    end

    if n2 < n1 then
        local v61 = n1
        local v63 = n2

        n2 = math.min(v61, v63 + v1.SteerSpeed)
    else
        local v64 = n1
        local v66 = n2

        n2 = math.max(v64, v66 - v1.SteerSpeed)
    end

    local v69 = 1 - math.min(Value.DriveSeat.Velocity.Magnitude / v1.SteerDecay, 1 - v1.MinSteer)

    for _, child in pairs(Value.Wheels:GetChildren()) do
        if child.Name == "F" then
            local Steer = child.Arm.Steer
            local _CFrame = Value.Wheels.F.Base.CFrame
            local Angles = CFrame.Angles
            local v71 = n2

            Steer.cframe = _CFrame * Angles(0, -math.rad(v71 * v1.SteerInner * v69), 0)
        elseif child.Name == "FL" then
            if n2 >= 0 then
                local Steer = child.Arm.Steer
                local _CFrame = Value.Wheels.FL.Base.CFrame
                local Angles = CFrame.Angles
                local v73 = n2

                Steer.cframe = _CFrame * Angles(0, -math.rad(v73 * v1.SteerOuter * v69), 0)
            else
                local Steer = child.Arm.Steer
                local _CFrame = Value.Wheels.FL.Base.CFrame
                local Angles = CFrame.Angles
                local v75 = n2

                Steer.cframe = _CFrame * Angles(0, -math.rad(v75 * v1.SteerInner * v69), 0)
            end
        elseif child.Name == "FR" then
            if n2 >= 0 then
                local Steer = child.Arm.Steer
                local _CFrame = Value.Wheels.FR.Base.CFrame
                local Angles = CFrame.Angles
                local v77 = n2

                Steer.cframe = _CFrame * Angles(0, -math.rad(v77 * v1.SteerInner * v69), 0)
            else
                local Steer = child.Arm.Steer
                local _CFrame = Value.Wheels.FR.Base.CFrame
                local Angles = CFrame.Angles
                local v79 = n2

                Steer.cframe = _CFrame * Angles(0, -math.rad(v79 * v1.SteerOuter * v69), 0)
            end
        end
    end
end

function Engine() -- line: 277
    -- upvalues: Value (copy), v1 (copy), v2 (ref), n3 (ref), n4 (ref), v3 (ref), n5 (ref), n6 (ref), n7 (ref), n8 (ref), v5 (ref), v9 (ref), v10 (ref), v11 (ref), n10 (ref), t1 (copy)
    if n8 == 0 then
        v3 = false
    end

    local v80 = v1.IdleRPM

    if not v2 then
        n8 = 0
        v3 = false
        n3 = v1.IdleThrottle
        v80 = 0
    end

    local n12 = 0

    for _, v81 in pairs(t1) do
        if n12 < v81.RotVelocity.Magnitude then
            n12 = v81.RotVelocity.Magnitude
        end
    end

    local v82, v83, v84, lookVector, v85, v86

    if v3 then
        v84 = n12 * v1.Ratios[n8 + 2] * v1.FinalDrive * 30 / 3.141592653589793
        v82 = v1.Redline + 100
        v83 = math.min(v84, v82)
        lookVector = math.max(v83, v80)
        v84 = math.abs(lookVector - n5) / v1.ClutchTol
        v83 = math.min(v84, 0.9)
        n5 = (n5 * 2 * v83 + lookVector * 2 * (1 - v83)) / 2

        local v87 = v1.Horsepower / 2

        v86 = v1.IdleOffset

        local v88 = 3.141592653589793 / ((math.min(10, v86) / 100 + 1) * v1.PeakRPM)
        local v89 = n5

        v85 = v1.IdleOffset
        n6 = v87 * math.sin(v88 * (v89 - (2 - (math.min(10, v85) / 100 + 1)) * v1.PeakRPM / 2)) + v1.Horsepower / 2
        n7 = n6 * 5250 / n5 * v1.Ratios[n8 + 2] * v1.FinalDrive
    else
        if n3 - v1.IdleThrottle > 0 then
            v83 = n5 + v1.RevAccel * n3
            v84 = v1.Redline + 100
            n5 = math.min(v83, v84)
        else
            v83 = n5 - v1.RevDecay
            n5 = math.max(v83, v80)
        end

        n7 = 0
    end

    if n5 > v1.Redline then
        if n8 < #v1.Ratios - 2 then
            n5 -= v1.RevBounce
        else
            n5 -= v1.RevBounce * 0.5
        end

        v80 = 0
    else
        v80 = (v1.Redline + 100) * 3.141592653589793 / (30 * v1.Ratios[n8 + 2] * v1.FinalDrive)
    end

    if v5 == "Auto" and v2 then
        v3 = true

        if n8 == 0 then
            n8 = 1
        end

        if n8 >= 1 then
            if n8 == 1 and n4 > 0 and Value.DriveSeat.Velocity.Magnitude < 20 then
                n8 = -1
            elseif v1.AutoShiftMode == "RPM" then
                if n5 > v1.PeakRPM + v1.AutoUpThresh then
                    v83 = n8 + 1
                    v84 = #v1.Ratios - 2
                    n8 = math.min(v83, v84)
                else
                    v84 = n12 * v1.Ratios[n8 + 1] * v1.FinalDrive * 30 / 3.141592653589793
                    v82 = v1.Redline + 100
                    v83 = math.min(v84, v82)
                    v84 = v1.IdleRPM

                    if math.max(v83, v84) < v1.PeakRPM - v1.AutoDownThresh then
                        v83 = n8 - 1
                        n8 = math.max(v83, 1)
                    end
                end
            else
                lookVector = Value.DriveSeat.Velocity.Magnitude
                v84 = n10 * 3.141592653589793 * (v1.PeakRPM + v1.AutoUpThresh) / 60 / v1.Ratios[n8 + 2] / v1.FinalDrive

                if math.ceil(v84) < lookVector then
                    v83 = n8 + 1
                    v84 = #v1.Ratios - 2
                    n8 = math.min(v83, v84)
                else
                    lookVector = Value.DriveSeat.Velocity.Magnitude
                    v84 = n10 * 3.141592653589793 * (v1.PeakRPM - v1.AutoDownThresh) / 60 / v1.Ratios[n8 + 1] / v1.FinalDrive

                    if lookVector < math.ceil(v84) then
                        v83 = n8 - 1
                        n8 = math.max(v83, 1)
                    end
                end
            end
        elseif n3 - v1.IdleThrottle > 0 and Value.DriveSeat.Velocity.Magnitude < 20 then
            n8 = 1
        end
    end

    n12 = 0
    lookVector = 0
    v83 = 0
    v84 = 0

    for _, child in pairs(Value.Wheels:GetChildren()) do
        if child.Name == "FL" or child.Name == "FR" or child.Name == "F" then
            n12 += child.RotVelocity.Magnitude
            lookVector += 1
        elseif child.Name == "RL" or child.Name == "RR" or child.Name == "R" then
            v83 += child.RotVelocity.Magnitude
            v84 += 1
        end
    end

    n12 /= lookVector
    v83 /= v84
    v84 = (n12 + v83) / 2

    for _, child in pairs(Value.Wheels:GetChildren()) do
        lookVector = child.Axle.CFrame.lookVector

        local v100 = if child.Name == "FL" or child.Name == "RL" then -1 else 1

        if v1.Config ~= "AWD" then
            n7 *= 1.3
        end

        local v101, v102, v103, v104, new, v105, v106

        if child.Name == "FL" or child.Name == "FR" then
            v101 = (child.RotVelocity.Magnitude - n12) / n12
            v105 = v1.FDiffSlipThres
            v106 = 1 + v101 / (math.max(v105, 1) / 100) * ((v1.FDiffLockThres - 50) / 50)
            v104 = math.min(1, v106)
            v102 = math.max(0, v104)

            if v1.Config == "AWD" then
                v103 = (n12 - v84) / v84
                new = v1.CDiffSlipThres
                v106 = v102 * (1 + v103 / (math.max(new, 1) / 100) * ((v1.CDiffLockThres - 50) / 50))
                v104 = math.min(1, v106)
                v102 = math.max(0, v104)
            end
        elseif child.Name == "RL" or child.Name == "RR" then
            v101 = (child.RotVelocity.Magnitude - v83) / v83
            v105 = v1.RDiffSlipThres
            v106 = 1 + v101 / (math.max(v105, 1) / 100) * ((v1.RDiffLockThres - 50) / 50)
            v104 = math.min(1, v106)
            v102 = math.max(0, v104)

            if v1.Config == "AWD" then
                v103 = (v83 - v84) / v84
                new = v1.CDiffSlipThres
                v106 = v102 * (1 + v103 / (math.max(new, 1) / 100) * ((v1.CDiffLockThres - 50) / 50))
                v104 = math.min(1, v106)
                v102 = math.max(0, v104)
            end
        else
            v102 = 1
        end

        if v9 then
            if v1.Config == "FWD" then
                local v107 = v1.Config

                if v107 == "FWD" then
                    v107 = child.Name

                    if v107 == "RR" then
                        v102 = child["#AV"]
                        v106 = lookVector.x
                        v86 = math.abs(v106)
                        v106 = math.abs(lookVector.y)
                        v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                        child["#AV"].angularvelocity = Vector3.new()
                    else
                        v107 = child.Name

                        if v107 == "RL" then
                            v102 = child["#AV"]
                            v106 = lookVector.x
                            v86 = math.abs(v106)
                            v106 = math.abs(lookVector.y)
                            v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                            child["#AV"].angularvelocity = Vector3.new()
                        else
                            v107 = v5

                            if v107 == "Manual" then
                                v107 = n4

                                if v107 == 0 then
                                    v107 = false

                                    for _, v110 in pairs(t1) do
                                        if v110 == child then
                                            v107 = true
                                        end
                                    end

                                    if v107 then
                                        local v111 = if script.Parent.IsOn.Value then 1 else 0

                                        v104 = n3
                                        v86 = v5

                                        if v86 == "Auto" then
                                            v86 = n8

                                            if v86 == -1 then
                                                v104 = n4
                                            end
                                        end

                                        v106 = v10

                                        if v106 then
                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                            v103 = math.abs(v105) - v1.TCSThreshold
                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                        else
                                            v86 = 1
                                        end

                                        v11 = v86 < 1
                                        v106 = if n8 == -1 then -1 else 1

                                        local v113 = child["#AV"]

                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                        local v115 = n7

                                        v113.maxTorque = new * v115 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v111
                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                    else
                                        child["#AV"].maxTorque = Vector3.new()
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                else
                                    v107 = v5

                                    if v107 == "Auto" then
                                        v107 = n8

                                        if v107 > -1 then
                                            v107 = n4

                                            if v107 == 0 then
                                                v107 = false

                                                for _, v116 in pairs(t1) do
                                                    if v116 == child then
                                                        v107 = true
                                                    end
                                                end

                                                if v107 then
                                                    local v117 = if script.Parent.IsOn.Value then 1 else 0

                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v119 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v121 = n7

                                                    v119.maxTorque = new * v121 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v117
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v107 = n8

                                                if v107 == -1 then
                                                    local v122 = n3

                                                    v107 = v122 - v1.IdleThrottle

                                                    if v107 == 0 then
                                                        v107 = false

                                                        for _, v123 in pairs(t1) do
                                                            if v123 == child then
                                                                v107 = true
                                                            end
                                                        end

                                                        if v107 then
                                                            v122 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v125 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v127 = n7

                                                            v125.maxTorque = new * v127 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v122
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v122 = v5

                                                        if v122 == "Auto" then
                                                            v122 = n8

                                                            if v122 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v122 = child["#AV"]

                                                        local v129 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v128 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v122.maxTorque = Vector3.new(v129, v128, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v130 = v5

                                                    if v130 == "Auto" then
                                                        v130 = n8

                                                        if v130 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v130 = child["#AV"]

                                                    local v132 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v131 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v130.maxTorque = Vector3.new(v132, v131, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v107 = n8

                                            if v107 == -1 then
                                                local v133 = n3

                                                v107 = v133 - v1.IdleThrottle

                                                if v107 == 0 then
                                                    v107 = false

                                                    for _, v134 in pairs(t1) do
                                                        if v134 == child then
                                                            v107 = true
                                                        end
                                                    end

                                                    if v107 then
                                                        v133 = if script.Parent.IsOn.Value then 1 else 0
                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v136 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v138 = n7

                                                        v136.maxTorque = new * v138 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v133
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4
                                                    v133 = v5

                                                    if v133 == "Auto" then
                                                        v133 = n8

                                                        if v133 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v133 = child["#AV"]

                                                    local v140 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v139 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v133.maxTorque = Vector3.new(v140, v139, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4

                                                local v141 = v5

                                                if v141 == "Auto" then
                                                    v141 = n8

                                                    if v141 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v141 = child["#AV"]

                                                local v143 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v142 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v141.maxTorque = Vector3.new(v143, v142, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v102 = n4

                                        local v144 = v5

                                        if v144 == "Auto" then
                                            v144 = n8

                                            if v144 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v144 = child["#AV"]

                                        local v146 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v145 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v144.maxTorque = Vector3.new(v146, v145, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                end
                            else
                                v107 = v5

                                if v107 == "Auto" then
                                    v107 = n8

                                    if v107 > -1 then
                                        v107 = n4

                                        if v107 == 0 then
                                            v107 = false

                                            for _, v147 in pairs(t1) do
                                                if v147 == child then
                                                    v107 = true
                                                end
                                            end

                                            if v107 then
                                                local v148 = if script.Parent.IsOn.Value then 1 else 0

                                                v104 = n3
                                                v86 = v5

                                                if v86 == "Auto" then
                                                    v86 = n8

                                                    if v86 == -1 then
                                                        v104 = n4
                                                    end
                                                end

                                                v106 = v10

                                                if v106 then
                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                else
                                                    v86 = 1
                                                end

                                                v11 = v86 < 1
                                                v106 = if n8 == -1 then -1 else 1

                                                local v150 = child["#AV"]

                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                local v152 = n7

                                                v150.maxTorque = new * v152 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v148
                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                            else
                                                child["#AV"].maxTorque = Vector3.new()
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v107 = n8

                                            if v107 == -1 then
                                                local v153 = n3

                                                v107 = v153 - v1.IdleThrottle

                                                if v107 == 0 then
                                                    v107 = false

                                                    for _, v154 in pairs(t1) do
                                                        if v154 == child then
                                                            v107 = true
                                                        end
                                                    end

                                                    if v107 then
                                                        v153 = if script.Parent.IsOn.Value then 1 else 0
                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v156 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v158 = n7

                                                        v156.maxTorque = new * v158 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v153
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4
                                                    v153 = v5

                                                    if v153 == "Auto" then
                                                        v153 = n8

                                                        if v153 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v153 = child["#AV"]

                                                    local v160 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v159 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v153.maxTorque = Vector3.new(v160, v159, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4

                                                local v161 = v5

                                                if v161 == "Auto" then
                                                    v161 = n8

                                                    if v161 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v161 = child["#AV"]

                                                local v163 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v162 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v161.maxTorque = Vector3.new(v163, v162, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v107 = n8

                                        if v107 == -1 then
                                            local v164 = n3

                                            v107 = v164 - v1.IdleThrottle

                                            if v107 == 0 then
                                                v107 = false

                                                for _, v165 in pairs(t1) do
                                                    if v165 == child then
                                                        v107 = true
                                                    end
                                                end

                                                if v107 then
                                                    v164 = if script.Parent.IsOn.Value then 1 else 0
                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v167 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v169 = n7

                                                    v167.maxTorque = new * v169 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v164
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4
                                                v164 = v5

                                                if v164 == "Auto" then
                                                    v164 = n8

                                                    if v164 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v164 = child["#AV"]

                                                local v171 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v170 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v164.maxTorque = Vector3.new(v171, v170, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v102 = n4

                                            local v172 = v5

                                            if v172 == "Auto" then
                                                v172 = n8

                                                if v172 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v172 = child["#AV"]

                                            local v174 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v173 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v172.maxTorque = Vector3.new(v174, v173, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                else
                                    v102 = n4

                                    local v175 = v5

                                    if v175 == "Auto" then
                                        v175 = n8

                                        if v175 == -1 then
                                            v102 = n3
                                        end
                                    end

                                    v175 = child["#AV"]

                                    local v177 = math.abs(lookVector.x)

                                    v85 = lookVector.y

                                    local v176 = math.abs(v85)

                                    v101 = lookVector.z
                                    v85 = math.abs(v101)
                                    v175.maxTorque = Vector3.new(v177, v176, v85) * v1.BrakeForce * v102
                                    child["#AV"].angularvelocity = Vector3.new()
                                end
                            end
                        end
                    end
                else
                    v107 = v5

                    if v107 == "Manual" then
                        v107 = n4

                        if v107 == 0 then
                            v107 = false

                            for _, v178 in pairs(t1) do
                                if v178 == child then
                                    v107 = true
                                end
                            end

                            if v107 then
                                local v179 = if script.Parent.IsOn.Value then 1 else 0

                                v104 = n3
                                v86 = v5

                                if v86 == "Auto" then
                                    v86 = n8

                                    if v86 == -1 then
                                        v104 = n4
                                    end
                                end

                                v106 = v10

                                if v106 then
                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                    v103 = math.abs(v105) - v1.TCSThreshold
                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                else
                                    v86 = 1
                                end

                                v11 = v86 < 1
                                v106 = if n8 == -1 then -1 else 1

                                local v181 = child["#AV"]

                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                local v183 = n7

                                v181.maxTorque = new * v183 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v179
                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                            else
                                child["#AV"].maxTorque = Vector3.new()
                                child["#AV"].angularvelocity = Vector3.new()
                            end
                        else
                            v107 = v5

                            if v107 == "Auto" then
                                v107 = n8

                                if v107 > -1 then
                                    v107 = n4

                                    if v107 == 0 then
                                        v107 = false

                                        for _, v184 in pairs(t1) do
                                            if v184 == child then
                                                v107 = true
                                            end
                                        end

                                        if v107 then
                                            local v185 = if script.Parent.IsOn.Value then 1 else 0

                                            v104 = n3
                                            v86 = v5

                                            if v86 == "Auto" then
                                                v86 = n8

                                                if v86 == -1 then
                                                    v104 = n4
                                                end
                                            end

                                            v106 = v10

                                            if v106 then
                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                            else
                                                v86 = 1
                                            end

                                            v11 = v86 < 1
                                            v106 = if n8 == -1 then -1 else 1

                                            local v187 = child["#AV"]

                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                            local v189 = n7

                                            v187.maxTorque = new * v189 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v185
                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                        else
                                            child["#AV"].maxTorque = Vector3.new()
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    else
                                        v107 = n8

                                        if v107 == -1 then
                                            local v190 = n3

                                            v107 = v190 - v1.IdleThrottle

                                            if v107 == 0 then
                                                v107 = false

                                                for _, v191 in pairs(t1) do
                                                    if v191 == child then
                                                        v107 = true
                                                    end
                                                end

                                                if v107 then
                                                    v190 = if script.Parent.IsOn.Value then 1 else 0
                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v193 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v195 = n7

                                                    v193.maxTorque = new * v195 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v190
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4
                                                v190 = v5

                                                if v190 == "Auto" then
                                                    v190 = n8

                                                    if v190 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v190 = child["#AV"]

                                                local v197 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v196 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v190.maxTorque = Vector3.new(v197, v196, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v102 = n4

                                            local v198 = v5

                                            if v198 == "Auto" then
                                                v198 = n8

                                                if v198 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v198 = child["#AV"]

                                            local v200 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v199 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v198.maxTorque = Vector3.new(v200, v199, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                else
                                    v107 = n8

                                    if v107 == -1 then
                                        local v201 = n3

                                        v107 = v201 - v1.IdleThrottle

                                        if v107 == 0 then
                                            v107 = false

                                            for _, v202 in pairs(t1) do
                                                if v202 == child then
                                                    v107 = true
                                                end
                                            end

                                            if v107 then
                                                v201 = if script.Parent.IsOn.Value then 1 else 0
                                                v104 = n3
                                                v86 = v5

                                                if v86 == "Auto" then
                                                    v86 = n8

                                                    if v86 == -1 then
                                                        v104 = n4
                                                    end
                                                end

                                                v106 = v10

                                                if v106 then
                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                else
                                                    v86 = 1
                                                end

                                                v11 = v86 < 1
                                                v106 = if n8 == -1 then -1 else 1

                                                local v204 = child["#AV"]

                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                local v206 = n7

                                                v204.maxTorque = new * v206 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v201
                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                            else
                                                child["#AV"].maxTorque = Vector3.new()
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v102 = n4
                                            v201 = v5

                                            if v201 == "Auto" then
                                                v201 = n8

                                                if v201 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v201 = child["#AV"]

                                            local v208 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v207 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v201.maxTorque = Vector3.new(v208, v207, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    else
                                        v102 = n4

                                        local v209 = v5

                                        if v209 == "Auto" then
                                            v209 = n8

                                            if v209 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v209 = child["#AV"]

                                        local v211 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v210 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v209.maxTorque = Vector3.new(v211, v210, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                end
                            else
                                v102 = n4

                                local v212 = v5

                                if v212 == "Auto" then
                                    v212 = n8

                                    if v212 == -1 then
                                        v102 = n3
                                    end
                                end

                                v212 = child["#AV"]

                                local v214 = math.abs(lookVector.x)

                                v85 = lookVector.y

                                local v213 = math.abs(v85)

                                v101 = lookVector.z
                                v85 = math.abs(v101)
                                v212.maxTorque = Vector3.new(v214, v213, v85) * v1.BrakeForce * v102
                                child["#AV"].angularvelocity = Vector3.new()
                            end
                        end
                    else
                        v107 = v5

                        if v107 == "Auto" then
                            v107 = n8

                            if v107 > -1 then
                                v107 = n4

                                if v107 == 0 then
                                    v107 = false

                                    for _, v215 in pairs(t1) do
                                        if v215 == child then
                                            v107 = true
                                        end
                                    end

                                    if v107 then
                                        local v216 = if script.Parent.IsOn.Value then 1 else 0

                                        v104 = n3
                                        v86 = v5

                                        if v86 == "Auto" then
                                            v86 = n8

                                            if v86 == -1 then
                                                v104 = n4
                                            end
                                        end

                                        v106 = v10

                                        if v106 then
                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                            v103 = math.abs(v105) - v1.TCSThreshold
                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                        else
                                            v86 = 1
                                        end

                                        v11 = v86 < 1
                                        v106 = if n8 == -1 then -1 else 1

                                        local v218 = child["#AV"]

                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                        local v220 = n7

                                        v218.maxTorque = new * v220 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v216
                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                    else
                                        child["#AV"].maxTorque = Vector3.new()
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                else
                                    v107 = n8

                                    if v107 == -1 then
                                        local v221 = n3

                                        v107 = v221 - v1.IdleThrottle

                                        if v107 == 0 then
                                            v107 = false

                                            for _, v222 in pairs(t1) do
                                                if v222 == child then
                                                    v107 = true
                                                end
                                            end

                                            if v107 then
                                                v221 = if script.Parent.IsOn.Value then 1 else 0
                                                v104 = n3
                                                v86 = v5

                                                if v86 == "Auto" then
                                                    v86 = n8

                                                    if v86 == -1 then
                                                        v104 = n4
                                                    end
                                                end

                                                v106 = v10

                                                if v106 then
                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                else
                                                    v86 = 1
                                                end

                                                v11 = v86 < 1
                                                v106 = if n8 == -1 then -1 else 1

                                                local v224 = child["#AV"]

                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                local v226 = n7

                                                v224.maxTorque = new * v226 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v221
                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                            else
                                                child["#AV"].maxTorque = Vector3.new()
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v102 = n4
                                            v221 = v5

                                            if v221 == "Auto" then
                                                v221 = n8

                                                if v221 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v221 = child["#AV"]

                                            local v228 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v227 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v221.maxTorque = Vector3.new(v228, v227, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    else
                                        v102 = n4

                                        local v229 = v5

                                        if v229 == "Auto" then
                                            v229 = n8

                                            if v229 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v229 = child["#AV"]

                                        local v231 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v230 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v229.maxTorque = Vector3.new(v231, v230, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                end
                            else
                                v107 = n8

                                if v107 == -1 then
                                    local v232 = n3

                                    v107 = v232 - v1.IdleThrottle

                                    if v107 == 0 then
                                        v107 = false

                                        for _, v233 in pairs(t1) do
                                            if v233 == child then
                                                v107 = true
                                            end
                                        end

                                        if v107 then
                                            v232 = if script.Parent.IsOn.Value then 1 else 0
                                            v104 = n3
                                            v86 = v5

                                            if v86 == "Auto" then
                                                v86 = n8

                                                if v86 == -1 then
                                                    v104 = n4
                                                end
                                            end

                                            v106 = v10

                                            if v106 then
                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                            else
                                                v86 = 1
                                            end

                                            v11 = v86 < 1
                                            v106 = if n8 == -1 then -1 else 1

                                            local v235 = child["#AV"]

                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                            local v237 = n7

                                            v235.maxTorque = new * v237 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v232
                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                        else
                                            child["#AV"].maxTorque = Vector3.new()
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    else
                                        v102 = n4
                                        v232 = v5

                                        if v232 == "Auto" then
                                            v232 = n8

                                            if v232 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v232 = child["#AV"]

                                        local v239 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v238 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v232.maxTorque = Vector3.new(v239, v238, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                else
                                    v102 = n4

                                    local v240 = v5

                                    if v240 == "Auto" then
                                        v240 = n8

                                        if v240 == -1 then
                                            v102 = n3
                                        end
                                    end

                                    v240 = child["#AV"]

                                    local v242 = math.abs(lookVector.x)

                                    v85 = lookVector.y

                                    local v241 = math.abs(v85)

                                    v101 = lookVector.z
                                    v85 = math.abs(v101)
                                    v240.maxTorque = Vector3.new(v242, v241, v85) * v1.BrakeForce * v102
                                    child["#AV"].angularvelocity = Vector3.new()
                                end
                            end
                        else
                            v102 = n4

                            local v243 = v5

                            if v243 == "Auto" then
                                v243 = n8

                                if v243 == -1 then
                                    v102 = n3
                                end
                            end

                            v243 = child["#AV"]

                            local v245 = math.abs(lookVector.x)

                            v85 = lookVector.y

                            local v244 = math.abs(v85)

                            v101 = lookVector.z
                            v85 = math.abs(v101)
                            v243.maxTorque = Vector3.new(v245, v244, v85) * v1.BrakeForce * v102
                            child["#AV"].angularvelocity = Vector3.new()
                        end
                    end
                end
            elseif child.Name == "FL" or child.Name == "FR" then
                local v246 = Value.DriveSeat.Velocity.Magnitude

                if v246 < 20 then
                    v102 = child["#AV"]
                    v106 = lookVector.x
                    v86 = math.abs(v106)
                    v106 = math.abs(lookVector.y)
                    v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                    child["#AV"].angularvelocity = Vector3.new()
                else
                    v246 = child.Name

                    if v246 == "RR" then
                        v246 = Value.DriveSeat.Velocity.Magnitude

                        if v246 >= 20 then
                            v102 = child["#AV"]
                            v106 = lookVector.x
                            v86 = math.abs(v106)
                            v106 = math.abs(lookVector.y)
                            v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                            child["#AV"].angularvelocity = Vector3.new()
                        else
                            v246 = v1.Config

                            if v246 == "FWD" then
                                v246 = child.Name

                                if v246 == "RR" then
                                    v102 = child["#AV"]
                                    v106 = lookVector.x
                                    v86 = math.abs(v106)
                                    v106 = math.abs(lookVector.y)
                                    v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                    child["#AV"].angularvelocity = Vector3.new()
                                else
                                    v246 = child.Name

                                    if v246 == "RL" then
                                        v102 = child["#AV"]
                                        v106 = lookVector.x
                                        v86 = math.abs(v106)
                                        v106 = math.abs(lookVector.y)
                                        v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                        child["#AV"].angularvelocity = Vector3.new()
                                    else
                                        v246 = v5

                                        if v246 == "Manual" then
                                            v246 = n4

                                            if v246 == 0 then
                                                v246 = false

                                                for _, v251 in pairs(t1) do
                                                    if v251 == child then
                                                        v246 = true
                                                    end
                                                end

                                                if v246 then
                                                    local v252 = if script.Parent.IsOn.Value then 1 else 0

                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v254 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v256 = n7

                                                    v254.maxTorque = new * v256 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v252
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v246 = v5

                                                if v246 == "Auto" then
                                                    v246 = n8

                                                    if v246 > -1 then
                                                        v246 = n4

                                                        if v246 == 0 then
                                                            v246 = false

                                                            for _, v257 in pairs(t1) do
                                                                if v257 == child then
                                                                    v246 = true
                                                                end
                                                            end

                                                            if v246 then
                                                                local v258 = if script.Parent.IsOn.Value then 1 else 0

                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v260 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v262 = n7

                                                                v260.maxTorque = new * v262 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v258
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v246 = n8

                                                            if v246 == -1 then
                                                                local v263 = n3

                                                                v246 = v263 - v1.IdleThrottle

                                                                if v246 == 0 then
                                                                    v246 = false

                                                                    for _, v264 in pairs(t1) do
                                                                        if v264 == child then
                                                                            v246 = true
                                                                        end
                                                                    end

                                                                    if v246 then
                                                                        v263 = if script.Parent.IsOn.Value then 1 else 0
                                                                        v104 = n3
                                                                        v86 = v5

                                                                        if v86 == "Auto" then
                                                                            v86 = n8

                                                                            if v86 == -1 then
                                                                                v104 = n4
                                                                            end
                                                                        end

                                                                        v106 = v10

                                                                        if v106 then
                                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                        else
                                                                            v86 = 1
                                                                        end

                                                                        v11 = v86 < 1
                                                                        v106 = if n8 == -1 then -1 else 1

                                                                        local v266 = child["#AV"]

                                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                        local v268 = n7

                                                                        v266.maxTorque = new * v268 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v263
                                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                    else
                                                                        child["#AV"].maxTorque = Vector3.new()
                                                                        child["#AV"].angularvelocity = Vector3.new()
                                                                    end
                                                                else
                                                                    v102 = n4
                                                                    v263 = v5

                                                                    if v263 == "Auto" then
                                                                        v263 = n8

                                                                        if v263 == -1 then
                                                                            v102 = n3
                                                                        end
                                                                    end

                                                                    v263 = child["#AV"]

                                                                    local v270 = math.abs(lookVector.x)

                                                                    v85 = lookVector.y

                                                                    local v269 = math.abs(v85)

                                                                    v101 = lookVector.z
                                                                    v85 = math.abs(v101)
                                                                    v263.maxTorque = Vector3.new(v270, v269, v85) * v1.BrakeForce * v102
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4

                                                                local v271 = v5

                                                                if v271 == "Auto" then
                                                                    v271 = n8

                                                                    if v271 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v271 = child["#AV"]

                                                                local v273 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v272 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v271.maxTorque = Vector3.new(v273, v272, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        end
                                                    else
                                                        v246 = n8

                                                        if v246 == -1 then
                                                            local v274 = n3

                                                            v246 = v274 - v1.IdleThrottle

                                                            if v246 == 0 then
                                                                v246 = false

                                                                for _, v275 in pairs(t1) do
                                                                    if v275 == child then
                                                                        v246 = true
                                                                    end
                                                                end

                                                                if v246 then
                                                                    v274 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v277 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v279 = n7

                                                                    v277.maxTorque = new * v279 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v274
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v274 = v5

                                                                if v274 == "Auto" then
                                                                    v274 = n8

                                                                    if v274 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v274 = child["#AV"]

                                                                local v281 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v280 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v274.maxTorque = Vector3.new(v281, v280, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v282 = v5

                                                            if v282 == "Auto" then
                                                                v282 = n8

                                                                if v282 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v282 = child["#AV"]

                                                            local v284 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v283 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v282.maxTorque = Vector3.new(v284, v283, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v102 = n4

                                                    local v285 = v5

                                                    if v285 == "Auto" then
                                                        v285 = n8

                                                        if v285 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v285 = child["#AV"]

                                                    local v287 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v286 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v285.maxTorque = Vector3.new(v287, v286, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v246 = v5

                                            if v246 == "Auto" then
                                                v246 = n8

                                                if v246 > -1 then
                                                    v246 = n4

                                                    if v246 == 0 then
                                                        v246 = false

                                                        for _, v288 in pairs(t1) do
                                                            if v288 == child then
                                                                v246 = true
                                                            end
                                                        end

                                                        if v246 then
                                                            local v289 = if script.Parent.IsOn.Value then 1 else 0

                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v291 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v293 = n7

                                                            v291.maxTorque = new * v293 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v289
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v246 = n8

                                                        if v246 == -1 then
                                                            local v294 = n3

                                                            v246 = v294 - v1.IdleThrottle

                                                            if v246 == 0 then
                                                                v246 = false

                                                                for _, v295 in pairs(t1) do
                                                                    if v295 == child then
                                                                        v246 = true
                                                                    end
                                                                end

                                                                if v246 then
                                                                    v294 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v297 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v299 = n7

                                                                    v297.maxTorque = new * v299 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v294
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v294 = v5

                                                                if v294 == "Auto" then
                                                                    v294 = n8

                                                                    if v294 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v294 = child["#AV"]

                                                                local v301 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v300 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v294.maxTorque = Vector3.new(v301, v300, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v302 = v5

                                                            if v302 == "Auto" then
                                                                v302 = n8

                                                                if v302 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v302 = child["#AV"]

                                                            local v304 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v303 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v302.maxTorque = Vector3.new(v304, v303, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v246 = n8

                                                    if v246 == -1 then
                                                        local v305 = n3

                                                        v246 = v305 - v1.IdleThrottle

                                                        if v246 == 0 then
                                                            v246 = false

                                                            for _, v306 in pairs(t1) do
                                                                if v306 == child then
                                                                    v246 = true
                                                                end
                                                            end

                                                            if v246 then
                                                                v305 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v308 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v310 = n7

                                                                v308.maxTorque = new * v310 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v305
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v305 = v5

                                                            if v305 == "Auto" then
                                                                v305 = n8

                                                                if v305 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v305 = child["#AV"]

                                                            local v312 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v311 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v305.maxTorque = Vector3.new(v312, v311, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v313 = v5

                                                        if v313 == "Auto" then
                                                            v313 = n8

                                                            if v313 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v313 = child["#AV"]

                                                        local v315 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v314 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v313.maxTorque = Vector3.new(v315, v314, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v102 = n4

                                                local v316 = v5

                                                if v316 == "Auto" then
                                                    v316 = n8

                                                    if v316 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v316 = child["#AV"]

                                                local v318 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v317 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v316.maxTorque = Vector3.new(v318, v317, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    end
                                end
                            else
                                v246 = v5

                                if v246 == "Manual" then
                                    v246 = n4

                                    if v246 == 0 then
                                        v246 = false

                                        for _, v319 in pairs(t1) do
                                            if v319 == child then
                                                v246 = true
                                            end
                                        end

                                        if v246 then
                                            local v320 = if script.Parent.IsOn.Value then 1 else 0

                                            v104 = n3
                                            v86 = v5

                                            if v86 == "Auto" then
                                                v86 = n8

                                                if v86 == -1 then
                                                    v104 = n4
                                                end
                                            end

                                            v106 = v10

                                            if v106 then
                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                            else
                                                v86 = 1
                                            end

                                            v11 = v86 < 1
                                            v106 = if n8 == -1 then -1 else 1

                                            local v322 = child["#AV"]

                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                            local v324 = n7

                                            v322.maxTorque = new * v324 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v320
                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                        else
                                            child["#AV"].maxTorque = Vector3.new()
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    else
                                        v246 = v5

                                        if v246 == "Auto" then
                                            v246 = n8

                                            if v246 > -1 then
                                                v246 = n4

                                                if v246 == 0 then
                                                    v246 = false

                                                    for _, v325 in pairs(t1) do
                                                        if v325 == child then
                                                            v246 = true
                                                        end
                                                    end

                                                    if v246 then
                                                        local v326 = if script.Parent.IsOn.Value then 1 else 0

                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v328 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v330 = n7

                                                        v328.maxTorque = new * v330 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v326
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v246 = n8

                                                    if v246 == -1 then
                                                        local v331 = n3

                                                        v246 = v331 - v1.IdleThrottle

                                                        if v246 == 0 then
                                                            v246 = false

                                                            for _, v332 in pairs(t1) do
                                                                if v332 == child then
                                                                    v246 = true
                                                                end
                                                            end

                                                            if v246 then
                                                                v331 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v334 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v336 = n7

                                                                v334.maxTorque = new * v336 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v331
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v331 = v5

                                                            if v331 == "Auto" then
                                                                v331 = n8

                                                                if v331 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v331 = child["#AV"]

                                                            local v338 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v337 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v331.maxTorque = Vector3.new(v338, v337, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v339 = v5

                                                        if v339 == "Auto" then
                                                            v339 = n8

                                                            if v339 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v339 = child["#AV"]

                                                        local v341 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v340 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v339.maxTorque = Vector3.new(v341, v340, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v246 = n8

                                                if v246 == -1 then
                                                    local v342 = n3

                                                    v246 = v342 - v1.IdleThrottle

                                                    if v246 == 0 then
                                                        v246 = false

                                                        for _, v343 in pairs(t1) do
                                                            if v343 == child then
                                                                v246 = true
                                                            end
                                                        end

                                                        if v246 then
                                                            v342 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v345 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v347 = n7

                                                            v345.maxTorque = new * v347 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v342
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v342 = v5

                                                        if v342 == "Auto" then
                                                            v342 = n8

                                                            if v342 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v342 = child["#AV"]

                                                        local v349 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v348 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v342.maxTorque = Vector3.new(v349, v348, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v350 = v5

                                                    if v350 == "Auto" then
                                                        v350 = n8

                                                        if v350 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v350 = child["#AV"]

                                                    local v352 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v351 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v350.maxTorque = Vector3.new(v352, v351, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v102 = n4

                                            local v353 = v5

                                            if v353 == "Auto" then
                                                v353 = n8

                                                if v353 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v353 = child["#AV"]

                                            local v355 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v354 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v353.maxTorque = Vector3.new(v355, v354, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                else
                                    v246 = v5

                                    if v246 == "Auto" then
                                        v246 = n8

                                        if v246 > -1 then
                                            v246 = n4

                                            if v246 == 0 then
                                                v246 = false

                                                for _, v356 in pairs(t1) do
                                                    if v356 == child then
                                                        v246 = true
                                                    end
                                                end

                                                if v246 then
                                                    local v357 = if script.Parent.IsOn.Value then 1 else 0

                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v359 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v361 = n7

                                                    v359.maxTorque = new * v361 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v357
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v246 = n8

                                                if v246 == -1 then
                                                    local v362 = n3

                                                    v246 = v362 - v1.IdleThrottle

                                                    if v246 == 0 then
                                                        v246 = false

                                                        for _, v363 in pairs(t1) do
                                                            if v363 == child then
                                                                v246 = true
                                                            end
                                                        end

                                                        if v246 then
                                                            v362 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v365 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v367 = n7

                                                            v365.maxTorque = new * v367 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v362
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v362 = v5

                                                        if v362 == "Auto" then
                                                            v362 = n8

                                                            if v362 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v362 = child["#AV"]

                                                        local v369 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v368 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v362.maxTorque = Vector3.new(v369, v368, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v370 = v5

                                                    if v370 == "Auto" then
                                                        v370 = n8

                                                        if v370 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v370 = child["#AV"]

                                                    local v372 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v371 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v370.maxTorque = Vector3.new(v372, v371, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v246 = n8

                                            if v246 == -1 then
                                                local v373 = n3

                                                v246 = v373 - v1.IdleThrottle

                                                if v246 == 0 then
                                                    v246 = false

                                                    for _, v374 in pairs(t1) do
                                                        if v374 == child then
                                                            v246 = true
                                                        end
                                                    end

                                                    if v246 then
                                                        v373 = if script.Parent.IsOn.Value then 1 else 0
                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v376 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v378 = n7

                                                        v376.maxTorque = new * v378 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v373
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4
                                                    v373 = v5

                                                    if v373 == "Auto" then
                                                        v373 = n8

                                                        if v373 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v373 = child["#AV"]

                                                    local v380 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v379 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v373.maxTorque = Vector3.new(v380, v379, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4

                                                local v381 = v5

                                                if v381 == "Auto" then
                                                    v381 = n8

                                                    if v381 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v381 = child["#AV"]

                                                local v383 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v382 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v381.maxTorque = Vector3.new(v383, v382, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v102 = n4

                                        local v384 = v5

                                        if v384 == "Auto" then
                                            v384 = n8

                                            if v384 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v384 = child["#AV"]

                                        local v386 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v385 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v384.maxTorque = Vector3.new(v386, v385, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                end
                            end
                        end
                    else
                        v246 = child.Name

                        if v246 == "RL" then
                            v246 = Value.DriveSeat.Velocity.Magnitude

                            if v246 >= 20 then
                                v102 = child["#AV"]
                                v106 = lookVector.x
                                v86 = math.abs(v106)
                                v106 = math.abs(lookVector.y)
                                v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                child["#AV"].angularvelocity = Vector3.new()
                            else
                                v246 = v1.Config

                                if v246 == "FWD" then
                                    v246 = child.Name

                                    if v246 == "RR" then
                                        v102 = child["#AV"]
                                        v106 = lookVector.x
                                        v86 = math.abs(v106)
                                        v106 = math.abs(lookVector.y)
                                        v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                        child["#AV"].angularvelocity = Vector3.new()
                                    else
                                        v246 = child.Name

                                        if v246 == "RL" then
                                            v102 = child["#AV"]
                                            v106 = lookVector.x
                                            v86 = math.abs(v106)
                                            v106 = math.abs(lookVector.y)
                                            v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                            child["#AV"].angularvelocity = Vector3.new()
                                        else
                                            v246 = v5

                                            if v246 == "Manual" then
                                                v246 = n4

                                                if v246 == 0 then
                                                    v246 = false

                                                    for _, v390 in pairs(t1) do
                                                        if v390 == child then
                                                            v246 = true
                                                        end
                                                    end

                                                    if v246 then
                                                        local v391 = if script.Parent.IsOn.Value then 1 else 0

                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v393 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v395 = n7

                                                        v393.maxTorque = new * v395 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v391
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v246 = v5

                                                    if v246 == "Auto" then
                                                        v246 = n8

                                                        if v246 > -1 then
                                                            v246 = n4

                                                            if v246 == 0 then
                                                                v246 = false

                                                                for _, v396 in pairs(t1) do
                                                                    if v396 == child then
                                                                        v246 = true
                                                                    end
                                                                end

                                                                if v246 then
                                                                    local v397 = if script.Parent.IsOn.Value then 1 else 0

                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v399 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v401 = n7

                                                                    v399.maxTorque = new * v401 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v397
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v246 = n8

                                                                if v246 == -1 then
                                                                    local v402 = n3

                                                                    v246 = v402 - v1.IdleThrottle

                                                                    if v246 == 0 then
                                                                        v246 = false

                                                                        for _, v403 in pairs(t1) do
                                                                            if v403 == child then
                                                                                v246 = true
                                                                            end
                                                                        end

                                                                        if v246 then
                                                                            v402 = if script.Parent.IsOn.Value then 1 else 0
                                                                            v104 = n3
                                                                            v86 = v5

                                                                            if v86 == "Auto" then
                                                                                v86 = n8

                                                                                if v86 == -1 then
                                                                                    v104 = n4
                                                                                end
                                                                            end

                                                                            v106 = v10

                                                                            if v106 then
                                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                            else
                                                                                v86 = 1
                                                                            end

                                                                            v11 = v86 < 1
                                                                            v106 = if n8 == -1 then -1 else 1

                                                                            local v405 = child["#AV"]

                                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                            local v407 = n7

                                                                            v405.maxTorque = new * v407 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v402
                                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                        else
                                                                            child["#AV"].maxTorque = Vector3.new()
                                                                            child["#AV"].angularvelocity = Vector3.new()
                                                                        end
                                                                    else
                                                                        v102 = n4
                                                                        v402 = v5

                                                                        if v402 == "Auto" then
                                                                            v402 = n8

                                                                            if v402 == -1 then
                                                                                v102 = n3
                                                                            end
                                                                        end

                                                                        v402 = child["#AV"]

                                                                        local v409 = math.abs(lookVector.x)

                                                                        v85 = lookVector.y

                                                                        local v408 = math.abs(v85)

                                                                        v101 = lookVector.z
                                                                        v85 = math.abs(v101)
                                                                        v402.maxTorque = Vector3.new(v409, v408, v85) * v1.BrakeForce * v102
                                                                        child["#AV"].angularvelocity = Vector3.new()
                                                                    end
                                                                else
                                                                    v102 = n4

                                                                    local v410 = v5

                                                                    if v410 == "Auto" then
                                                                        v410 = n8

                                                                        if v410 == -1 then
                                                                            v102 = n3
                                                                        end
                                                                    end

                                                                    v410 = child["#AV"]

                                                                    local v412 = math.abs(lookVector.x)

                                                                    v85 = lookVector.y

                                                                    local v411 = math.abs(v85)

                                                                    v101 = lookVector.z
                                                                    v85 = math.abs(v101)
                                                                    v410.maxTorque = Vector3.new(v412, v411, v85) * v1.BrakeForce * v102
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            end
                                                        else
                                                            v246 = n8

                                                            if v246 == -1 then
                                                                local v413 = n3

                                                                v246 = v413 - v1.IdleThrottle

                                                                if v246 == 0 then
                                                                    v246 = false

                                                                    for _, v414 in pairs(t1) do
                                                                        if v414 == child then
                                                                            v246 = true
                                                                        end
                                                                    end

                                                                    if v246 then
                                                                        v413 = if script.Parent.IsOn.Value then 1 else 0
                                                                        v104 = n3
                                                                        v86 = v5

                                                                        if v86 == "Auto" then
                                                                            v86 = n8

                                                                            if v86 == -1 then
                                                                                v104 = n4
                                                                            end
                                                                        end

                                                                        v106 = v10

                                                                        if v106 then
                                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                        else
                                                                            v86 = 1
                                                                        end

                                                                        v11 = v86 < 1
                                                                        v106 = if n8 == -1 then -1 else 1

                                                                        local v416 = child["#AV"]

                                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                        local v418 = n7

                                                                        v416.maxTorque = new * v418 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v413
                                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                    else
                                                                        child["#AV"].maxTorque = Vector3.new()
                                                                        child["#AV"].angularvelocity = Vector3.new()
                                                                    end
                                                                else
                                                                    v102 = n4
                                                                    v413 = v5

                                                                    if v413 == "Auto" then
                                                                        v413 = n8

                                                                        if v413 == -1 then
                                                                            v102 = n3
                                                                        end
                                                                    end

                                                                    v413 = child["#AV"]

                                                                    local v420 = math.abs(lookVector.x)

                                                                    v85 = lookVector.y

                                                                    local v419 = math.abs(v85)

                                                                    v101 = lookVector.z
                                                                    v85 = math.abs(v101)
                                                                    v413.maxTorque = Vector3.new(v420, v419, v85) * v1.BrakeForce * v102
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4

                                                                local v421 = v5

                                                                if v421 == "Auto" then
                                                                    v421 = n8

                                                                    if v421 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v421 = child["#AV"]

                                                                local v423 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v422 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v421.maxTorque = Vector3.new(v423, v422, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v424 = v5

                                                        if v424 == "Auto" then
                                                            v424 = n8

                                                            if v424 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v424 = child["#AV"]

                                                        local v426 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v425 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v424.maxTorque = Vector3.new(v426, v425, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v246 = v5

                                                if v246 == "Auto" then
                                                    v246 = n8

                                                    if v246 > -1 then
                                                        v246 = n4

                                                        if v246 == 0 then
                                                            v246 = false

                                                            for _, v427 in pairs(t1) do
                                                                if v427 == child then
                                                                    v246 = true
                                                                end
                                                            end

                                                            if v246 then
                                                                local v428 = if script.Parent.IsOn.Value then 1 else 0

                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v430 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v432 = n7

                                                                v430.maxTorque = new * v432 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v428
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v246 = n8

                                                            if v246 == -1 then
                                                                local v433 = n3

                                                                v246 = v433 - v1.IdleThrottle

                                                                if v246 == 0 then
                                                                    v246 = false

                                                                    for _, v434 in pairs(t1) do
                                                                        if v434 == child then
                                                                            v246 = true
                                                                        end
                                                                    end

                                                                    if v246 then
                                                                        v433 = if script.Parent.IsOn.Value then 1 else 0
                                                                        v104 = n3
                                                                        v86 = v5

                                                                        if v86 == "Auto" then
                                                                            v86 = n8

                                                                            if v86 == -1 then
                                                                                v104 = n4
                                                                            end
                                                                        end

                                                                        v106 = v10

                                                                        if v106 then
                                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                        else
                                                                            v86 = 1
                                                                        end

                                                                        v11 = v86 < 1
                                                                        v106 = if n8 == -1 then -1 else 1

                                                                        local v436 = child["#AV"]

                                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                        local v438 = n7

                                                                        v436.maxTorque = new * v438 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v433
                                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                    else
                                                                        child["#AV"].maxTorque = Vector3.new()
                                                                        child["#AV"].angularvelocity = Vector3.new()
                                                                    end
                                                                else
                                                                    v102 = n4
                                                                    v433 = v5

                                                                    if v433 == "Auto" then
                                                                        v433 = n8

                                                                        if v433 == -1 then
                                                                            v102 = n3
                                                                        end
                                                                    end

                                                                    v433 = child["#AV"]

                                                                    local v440 = math.abs(lookVector.x)

                                                                    v85 = lookVector.y

                                                                    local v439 = math.abs(v85)

                                                                    v101 = lookVector.z
                                                                    v85 = math.abs(v101)
                                                                    v433.maxTorque = Vector3.new(v440, v439, v85) * v1.BrakeForce * v102
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4

                                                                local v441 = v5

                                                                if v441 == "Auto" then
                                                                    v441 = n8

                                                                    if v441 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v441 = child["#AV"]

                                                                local v443 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v442 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v441.maxTorque = Vector3.new(v443, v442, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        end
                                                    else
                                                        v246 = n8

                                                        if v246 == -1 then
                                                            local v444 = n3

                                                            v246 = v444 - v1.IdleThrottle

                                                            if v246 == 0 then
                                                                v246 = false

                                                                for _, v445 in pairs(t1) do
                                                                    if v445 == child then
                                                                        v246 = true
                                                                    end
                                                                end

                                                                if v246 then
                                                                    v444 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v447 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v449 = n7

                                                                    v447.maxTorque = new * v449 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v444
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v444 = v5

                                                                if v444 == "Auto" then
                                                                    v444 = n8

                                                                    if v444 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v444 = child["#AV"]

                                                                local v451 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v450 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v444.maxTorque = Vector3.new(v451, v450, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v452 = v5

                                                            if v452 == "Auto" then
                                                                v452 = n8

                                                                if v452 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v452 = child["#AV"]

                                                            local v454 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v453 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v452.maxTorque = Vector3.new(v454, v453, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v102 = n4

                                                    local v455 = v5

                                                    if v455 == "Auto" then
                                                        v455 = n8

                                                        if v455 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v455 = child["#AV"]

                                                    local v457 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v456 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v455.maxTorque = Vector3.new(v457, v456, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        end
                                    end
                                else
                                    v246 = v5

                                    if v246 == "Manual" then
                                        v246 = n4

                                        if v246 == 0 then
                                            v246 = false

                                            for _, v458 in pairs(t1) do
                                                if v458 == child then
                                                    v246 = true
                                                end
                                            end

                                            if v246 then
                                                local v459 = if script.Parent.IsOn.Value then 1 else 0

                                                v104 = n3
                                                v86 = v5

                                                if v86 == "Auto" then
                                                    v86 = n8

                                                    if v86 == -1 then
                                                        v104 = n4
                                                    end
                                                end

                                                v106 = v10

                                                if v106 then
                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                else
                                                    v86 = 1
                                                end

                                                v11 = v86 < 1
                                                v106 = if n8 == -1 then -1 else 1

                                                local v461 = child["#AV"]

                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                local v463 = n7

                                                v461.maxTorque = new * v463 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v459
                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                            else
                                                child["#AV"].maxTorque = Vector3.new()
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v246 = v5

                                            if v246 == "Auto" then
                                                v246 = n8

                                                if v246 > -1 then
                                                    v246 = n4

                                                    if v246 == 0 then
                                                        v246 = false

                                                        for _, v464 in pairs(t1) do
                                                            if v464 == child then
                                                                v246 = true
                                                            end
                                                        end

                                                        if v246 then
                                                            local v465 = if script.Parent.IsOn.Value then 1 else 0

                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v467 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v469 = n7

                                                            v467.maxTorque = new * v469 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v465
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v246 = n8

                                                        if v246 == -1 then
                                                            local v470 = n3

                                                            v246 = v470 - v1.IdleThrottle

                                                            if v246 == 0 then
                                                                v246 = false

                                                                for _, v471 in pairs(t1) do
                                                                    if v471 == child then
                                                                        v246 = true
                                                                    end
                                                                end

                                                                if v246 then
                                                                    v470 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v473 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v475 = n7

                                                                    v473.maxTorque = new * v475 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v470
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v470 = v5

                                                                if v470 == "Auto" then
                                                                    v470 = n8

                                                                    if v470 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v470 = child["#AV"]

                                                                local v477 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v476 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v470.maxTorque = Vector3.new(v477, v476, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v478 = v5

                                                            if v478 == "Auto" then
                                                                v478 = n8

                                                                if v478 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v478 = child["#AV"]

                                                            local v480 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v479 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v478.maxTorque = Vector3.new(v480, v479, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v246 = n8

                                                    if v246 == -1 then
                                                        local v481 = n3

                                                        v246 = v481 - v1.IdleThrottle

                                                        if v246 == 0 then
                                                            v246 = false

                                                            for _, v482 in pairs(t1) do
                                                                if v482 == child then
                                                                    v246 = true
                                                                end
                                                            end

                                                            if v246 then
                                                                v481 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v484 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v486 = n7

                                                                v484.maxTorque = new * v486 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v481
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v481 = v5

                                                            if v481 == "Auto" then
                                                                v481 = n8

                                                                if v481 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v481 = child["#AV"]

                                                            local v488 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v487 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v481.maxTorque = Vector3.new(v488, v487, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v489 = v5

                                                        if v489 == "Auto" then
                                                            v489 = n8

                                                            if v489 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v489 = child["#AV"]

                                                        local v491 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v490 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v489.maxTorque = Vector3.new(v491, v490, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v102 = n4

                                                local v492 = v5

                                                if v492 == "Auto" then
                                                    v492 = n8

                                                    if v492 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v492 = child["#AV"]

                                                local v494 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v493 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v492.maxTorque = Vector3.new(v494, v493, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v246 = v5

                                        if v246 == "Auto" then
                                            v246 = n8

                                            if v246 > -1 then
                                                v246 = n4

                                                if v246 == 0 then
                                                    v246 = false

                                                    for _, v495 in pairs(t1) do
                                                        if v495 == child then
                                                            v246 = true
                                                        end
                                                    end

                                                    if v246 then
                                                        local v496 = if script.Parent.IsOn.Value then 1 else 0

                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v498 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v500 = n7

                                                        v498.maxTorque = new * v500 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v496
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v246 = n8

                                                    if v246 == -1 then
                                                        local v501 = n3

                                                        v246 = v501 - v1.IdleThrottle

                                                        if v246 == 0 then
                                                            v246 = false

                                                            for _, v502 in pairs(t1) do
                                                                if v502 == child then
                                                                    v246 = true
                                                                end
                                                            end

                                                            if v246 then
                                                                v501 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v504 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v506 = n7

                                                                v504.maxTorque = new * v506 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v501
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v501 = v5

                                                            if v501 == "Auto" then
                                                                v501 = n8

                                                                if v501 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v501 = child["#AV"]

                                                            local v508 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v507 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v501.maxTorque = Vector3.new(v508, v507, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v509 = v5

                                                        if v509 == "Auto" then
                                                            v509 = n8

                                                            if v509 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v509 = child["#AV"]

                                                        local v511 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v510 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v509.maxTorque = Vector3.new(v511, v510, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v246 = n8

                                                if v246 == -1 then
                                                    local v512 = n3

                                                    v246 = v512 - v1.IdleThrottle

                                                    if v246 == 0 then
                                                        v246 = false

                                                        for _, v513 in pairs(t1) do
                                                            if v513 == child then
                                                                v246 = true
                                                            end
                                                        end

                                                        if v246 then
                                                            v512 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v515 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v517 = n7

                                                            v515.maxTorque = new * v517 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v512
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v512 = v5

                                                        if v512 == "Auto" then
                                                            v512 = n8

                                                            if v512 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v512 = child["#AV"]

                                                        local v519 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v518 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v512.maxTorque = Vector3.new(v519, v518, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v520 = v5

                                                    if v520 == "Auto" then
                                                        v520 = n8

                                                        if v520 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v520 = child["#AV"]

                                                    local v522 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v521 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v520.maxTorque = Vector3.new(v522, v521, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v102 = n4

                                            local v523 = v5

                                            if v523 == "Auto" then
                                                v523 = n8

                                                if v523 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v523 = child["#AV"]

                                            local v525 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v524 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v523.maxTorque = Vector3.new(v525, v524, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                end
                            end
                        else
                            v246 = v1.Config

                            if v246 == "FWD" then
                                v246 = child.Name

                                if v246 == "RR" then
                                    v102 = child["#AV"]
                                    v106 = lookVector.x
                                    v86 = math.abs(v106)
                                    v106 = math.abs(lookVector.y)
                                    v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                    child["#AV"].angularvelocity = Vector3.new()
                                else
                                    v246 = child.Name

                                    if v246 == "RL" then
                                        v102 = child["#AV"]
                                        v106 = lookVector.x
                                        v86 = math.abs(v106)
                                        v106 = math.abs(lookVector.y)
                                        v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                        child["#AV"].angularvelocity = Vector3.new()
                                    else
                                        v246 = v5

                                        if v246 == "Manual" then
                                            v246 = n4

                                            if v246 == 0 then
                                                v246 = false

                                                for _, v528 in pairs(t1) do
                                                    if v528 == child then
                                                        v246 = true
                                                    end
                                                end

                                                if v246 then
                                                    local v529 = if script.Parent.IsOn.Value then 1 else 0

                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v531 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v533 = n7

                                                    v531.maxTorque = new * v533 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v529
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v246 = v5

                                                if v246 == "Auto" then
                                                    v246 = n8

                                                    if v246 > -1 then
                                                        v246 = n4

                                                        if v246 == 0 then
                                                            v246 = false

                                                            for _, v534 in pairs(t1) do
                                                                if v534 == child then
                                                                    v246 = true
                                                                end
                                                            end

                                                            if v246 then
                                                                local v535 = if script.Parent.IsOn.Value then 1 else 0

                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v537 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v539 = n7

                                                                v537.maxTorque = new * v539 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v535
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v246 = n8

                                                            if v246 == -1 then
                                                                local v540 = n3

                                                                v246 = v540 - v1.IdleThrottle

                                                                if v246 == 0 then
                                                                    v246 = false

                                                                    for _, v541 in pairs(t1) do
                                                                        if v541 == child then
                                                                            v246 = true
                                                                        end
                                                                    end

                                                                    if v246 then
                                                                        v540 = if script.Parent.IsOn.Value then 1 else 0
                                                                        v104 = n3
                                                                        v86 = v5

                                                                        if v86 == "Auto" then
                                                                            v86 = n8

                                                                            if v86 == -1 then
                                                                                v104 = n4
                                                                            end
                                                                        end

                                                                        v106 = v10

                                                                        if v106 then
                                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                        else
                                                                            v86 = 1
                                                                        end

                                                                        v11 = v86 < 1
                                                                        v106 = if n8 == -1 then -1 else 1

                                                                        local v543 = child["#AV"]

                                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                        local v545 = n7

                                                                        v543.maxTorque = new * v545 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v540
                                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                    else
                                                                        child["#AV"].maxTorque = Vector3.new()
                                                                        child["#AV"].angularvelocity = Vector3.new()
                                                                    end
                                                                else
                                                                    v102 = n4
                                                                    v540 = v5

                                                                    if v540 == "Auto" then
                                                                        v540 = n8

                                                                        if v540 == -1 then
                                                                            v102 = n3
                                                                        end
                                                                    end

                                                                    v540 = child["#AV"]

                                                                    local v547 = math.abs(lookVector.x)

                                                                    v85 = lookVector.y

                                                                    local v546 = math.abs(v85)

                                                                    v101 = lookVector.z
                                                                    v85 = math.abs(v101)
                                                                    v540.maxTorque = Vector3.new(v547, v546, v85) * v1.BrakeForce * v102
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4

                                                                local v548 = v5

                                                                if v548 == "Auto" then
                                                                    v548 = n8

                                                                    if v548 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v548 = child["#AV"]

                                                                local v550 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v549 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v548.maxTorque = Vector3.new(v550, v549, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        end
                                                    else
                                                        v246 = n8

                                                        if v246 == -1 then
                                                            local v551 = n3

                                                            v246 = v551 - v1.IdleThrottle

                                                            if v246 == 0 then
                                                                v246 = false

                                                                for _, v552 in pairs(t1) do
                                                                    if v552 == child then
                                                                        v246 = true
                                                                    end
                                                                end

                                                                if v246 then
                                                                    v551 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v554 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v556 = n7

                                                                    v554.maxTorque = new * v556 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v551
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v551 = v5

                                                                if v551 == "Auto" then
                                                                    v551 = n8

                                                                    if v551 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v551 = child["#AV"]

                                                                local v558 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v557 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v551.maxTorque = Vector3.new(v558, v557, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v559 = v5

                                                            if v559 == "Auto" then
                                                                v559 = n8

                                                                if v559 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v559 = child["#AV"]

                                                            local v561 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v560 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v559.maxTorque = Vector3.new(v561, v560, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v102 = n4

                                                    local v562 = v5

                                                    if v562 == "Auto" then
                                                        v562 = n8

                                                        if v562 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v562 = child["#AV"]

                                                    local v564 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v563 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v562.maxTorque = Vector3.new(v564, v563, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v246 = v5

                                            if v246 == "Auto" then
                                                v246 = n8

                                                if v246 > -1 then
                                                    v246 = n4

                                                    if v246 == 0 then
                                                        v246 = false

                                                        for _, v565 in pairs(t1) do
                                                            if v565 == child then
                                                                v246 = true
                                                            end
                                                        end

                                                        if v246 then
                                                            local v566 = if script.Parent.IsOn.Value then 1 else 0

                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v568 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v570 = n7

                                                            v568.maxTorque = new * v570 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v566
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v246 = n8

                                                        if v246 == -1 then
                                                            local v571 = n3

                                                            v246 = v571 - v1.IdleThrottle

                                                            if v246 == 0 then
                                                                v246 = false

                                                                for _, v572 in pairs(t1) do
                                                                    if v572 == child then
                                                                        v246 = true
                                                                    end
                                                                end

                                                                if v246 then
                                                                    v571 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v574 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v576 = n7

                                                                    v574.maxTorque = new * v576 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v571
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v571 = v5

                                                                if v571 == "Auto" then
                                                                    v571 = n8

                                                                    if v571 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v571 = child["#AV"]

                                                                local v578 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v577 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v571.maxTorque = Vector3.new(v578, v577, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v579 = v5

                                                            if v579 == "Auto" then
                                                                v579 = n8

                                                                if v579 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v579 = child["#AV"]

                                                            local v581 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v580 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v579.maxTorque = Vector3.new(v581, v580, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v246 = n8

                                                    if v246 == -1 then
                                                        local v582 = n3

                                                        v246 = v582 - v1.IdleThrottle

                                                        if v246 == 0 then
                                                            v246 = false

                                                            for _, v583 in pairs(t1) do
                                                                if v583 == child then
                                                                    v246 = true
                                                                end
                                                            end

                                                            if v246 then
                                                                v582 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v585 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v587 = n7

                                                                v585.maxTorque = new * v587 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v582
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v582 = v5

                                                            if v582 == "Auto" then
                                                                v582 = n8

                                                                if v582 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v582 = child["#AV"]

                                                            local v589 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v588 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v582.maxTorque = Vector3.new(v589, v588, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v590 = v5

                                                        if v590 == "Auto" then
                                                            v590 = n8

                                                            if v590 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v590 = child["#AV"]

                                                        local v592 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v591 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v590.maxTorque = Vector3.new(v592, v591, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v102 = n4

                                                local v593 = v5

                                                if v593 == "Auto" then
                                                    v593 = n8

                                                    if v593 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v593 = child["#AV"]

                                                local v595 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v594 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v593.maxTorque = Vector3.new(v595, v594, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    end
                                end
                            else
                                v246 = v5

                                if v246 == "Manual" then
                                    v246 = n4

                                    if v246 == 0 then
                                        v246 = false

                                        for _, v596 in pairs(t1) do
                                            if v596 == child then
                                                v246 = true
                                            end
                                        end

                                        if v246 then
                                            local v597 = if script.Parent.IsOn.Value then 1 else 0

                                            v104 = n3
                                            v86 = v5

                                            if v86 == "Auto" then
                                                v86 = n8

                                                if v86 == -1 then
                                                    v104 = n4
                                                end
                                            end

                                            v106 = v10

                                            if v106 then
                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                            else
                                                v86 = 1
                                            end

                                            v11 = v86 < 1
                                            v106 = if n8 == -1 then -1 else 1

                                            local v599 = child["#AV"]

                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                            local v601 = n7

                                            v599.maxTorque = new * v601 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v597
                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                        else
                                            child["#AV"].maxTorque = Vector3.new()
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    else
                                        v246 = v5

                                        if v246 == "Auto" then
                                            v246 = n8

                                            if v246 > -1 then
                                                v246 = n4

                                                if v246 == 0 then
                                                    v246 = false

                                                    for _, v602 in pairs(t1) do
                                                        if v602 == child then
                                                            v246 = true
                                                        end
                                                    end

                                                    if v246 then
                                                        local v603 = if script.Parent.IsOn.Value then 1 else 0

                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v605 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v607 = n7

                                                        v605.maxTorque = new * v607 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v603
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v246 = n8

                                                    if v246 == -1 then
                                                        local v608 = n3

                                                        v246 = v608 - v1.IdleThrottle

                                                        if v246 == 0 then
                                                            v246 = false

                                                            for _, v609 in pairs(t1) do
                                                                if v609 == child then
                                                                    v246 = true
                                                                end
                                                            end

                                                            if v246 then
                                                                v608 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v611 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v613 = n7

                                                                v611.maxTorque = new * v613 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v608
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v608 = v5

                                                            if v608 == "Auto" then
                                                                v608 = n8

                                                                if v608 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v608 = child["#AV"]

                                                            local v615 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v614 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v608.maxTorque = Vector3.new(v615, v614, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v616 = v5

                                                        if v616 == "Auto" then
                                                            v616 = n8

                                                            if v616 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v616 = child["#AV"]

                                                        local v618 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v617 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v616.maxTorque = Vector3.new(v618, v617, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v246 = n8

                                                if v246 == -1 then
                                                    local v619 = n3

                                                    v246 = v619 - v1.IdleThrottle

                                                    if v246 == 0 then
                                                        v246 = false

                                                        for _, v620 in pairs(t1) do
                                                            if v620 == child then
                                                                v246 = true
                                                            end
                                                        end

                                                        if v246 then
                                                            v619 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v622 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v624 = n7

                                                            v622.maxTorque = new * v624 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v619
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v619 = v5

                                                        if v619 == "Auto" then
                                                            v619 = n8

                                                            if v619 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v619 = child["#AV"]

                                                        local v626 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v625 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v619.maxTorque = Vector3.new(v626, v625, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v627 = v5

                                                    if v627 == "Auto" then
                                                        v627 = n8

                                                        if v627 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v627 = child["#AV"]

                                                    local v629 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v628 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v627.maxTorque = Vector3.new(v629, v628, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v102 = n4

                                            local v630 = v5

                                            if v630 == "Auto" then
                                                v630 = n8

                                                if v630 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v630 = child["#AV"]

                                            local v632 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v631 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v630.maxTorque = Vector3.new(v632, v631, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                else
                                    v246 = v5

                                    if v246 == "Auto" then
                                        v246 = n8

                                        if v246 > -1 then
                                            v246 = n4

                                            if v246 == 0 then
                                                v246 = false

                                                for _, v633 in pairs(t1) do
                                                    if v633 == child then
                                                        v246 = true
                                                    end
                                                end

                                                if v246 then
                                                    local v634 = if script.Parent.IsOn.Value then 1 else 0

                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v636 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v638 = n7

                                                    v636.maxTorque = new * v638 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v634
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v246 = n8

                                                if v246 == -1 then
                                                    local v639 = n3

                                                    v246 = v639 - v1.IdleThrottle

                                                    if v246 == 0 then
                                                        v246 = false

                                                        for _, v640 in pairs(t1) do
                                                            if v640 == child then
                                                                v246 = true
                                                            end
                                                        end

                                                        if v246 then
                                                            v639 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v642 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v644 = n7

                                                            v642.maxTorque = new * v644 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v639
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v639 = v5

                                                        if v639 == "Auto" then
                                                            v639 = n8

                                                            if v639 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v639 = child["#AV"]

                                                        local v646 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v645 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v639.maxTorque = Vector3.new(v646, v645, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v647 = v5

                                                    if v647 == "Auto" then
                                                        v647 = n8

                                                        if v647 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v647 = child["#AV"]

                                                    local v649 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v648 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v647.maxTorque = Vector3.new(v649, v648, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v246 = n8

                                            if v246 == -1 then
                                                local v650 = n3

                                                v246 = v650 - v1.IdleThrottle

                                                if v246 == 0 then
                                                    v246 = false

                                                    for _, v651 in pairs(t1) do
                                                        if v651 == child then
                                                            v246 = true
                                                        end
                                                    end

                                                    if v246 then
                                                        v650 = if script.Parent.IsOn.Value then 1 else 0
                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v653 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v655 = n7

                                                        v653.maxTorque = new * v655 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v650
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4
                                                    v650 = v5

                                                    if v650 == "Auto" then
                                                        v650 = n8

                                                        if v650 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v650 = child["#AV"]

                                                    local v657 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v656 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v650.maxTorque = Vector3.new(v657, v656, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4

                                                local v658 = v5

                                                if v658 == "Auto" then
                                                    v658 = n8

                                                    if v658 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v658 = child["#AV"]

                                                local v660 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v659 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v658.maxTorque = Vector3.new(v660, v659, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v102 = n4

                                        local v661 = v5

                                        if v661 == "Auto" then
                                            v661 = n8

                                            if v661 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v661 = child["#AV"]

                                        local v663 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v662 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v661.maxTorque = Vector3.new(v663, v662, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                end
                            end
                        end
                    end
                end
            else
                local v664 = child.Name

                if v664 == "RR" then
                    v664 = Value.DriveSeat.Velocity.Magnitude

                    if v664 >= 20 then
                        v102 = child["#AV"]
                        v106 = lookVector.x
                        v86 = math.abs(v106)
                        v106 = math.abs(lookVector.y)
                        v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                        child["#AV"].angularvelocity = Vector3.new()
                    else
                        v664 = v1.Config

                        if v664 == "FWD" then
                            v664 = child.Name

                            if v664 == "RR" then
                                v102 = child["#AV"]
                                v106 = lookVector.x
                                v86 = math.abs(v106)
                                v106 = math.abs(lookVector.y)
                                v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                child["#AV"].angularvelocity = Vector3.new()
                            else
                                v664 = child.Name

                                if v664 == "RL" then
                                    v102 = child["#AV"]
                                    v106 = lookVector.x
                                    v86 = math.abs(v106)
                                    v106 = math.abs(lookVector.y)
                                    v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                    child["#AV"].angularvelocity = Vector3.new()
                                else
                                    v664 = v5

                                    if v664 == "Manual" then
                                        v664 = n4

                                        if v664 == 0 then
                                            v664 = false

                                            for _, v668 in pairs(t1) do
                                                if v668 == child then
                                                    v664 = true
                                                end
                                            end

                                            if v664 then
                                                local v669 = if script.Parent.IsOn.Value then 1 else 0

                                                v104 = n3
                                                v86 = v5

                                                if v86 == "Auto" then
                                                    v86 = n8

                                                    if v86 == -1 then
                                                        v104 = n4
                                                    end
                                                end

                                                v106 = v10

                                                if v106 then
                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                else
                                                    v86 = 1
                                                end

                                                v11 = v86 < 1
                                                v106 = if n8 == -1 then -1 else 1

                                                local v671 = child["#AV"]

                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                local v673 = n7

                                                v671.maxTorque = new * v673 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v669
                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                            else
                                                child["#AV"].maxTorque = Vector3.new()
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v664 = v5

                                            if v664 == "Auto" then
                                                v664 = n8

                                                if v664 > -1 then
                                                    v664 = n4

                                                    if v664 == 0 then
                                                        v664 = false

                                                        for _, v674 in pairs(t1) do
                                                            if v674 == child then
                                                                v664 = true
                                                            end
                                                        end

                                                        if v664 then
                                                            local v675 = if script.Parent.IsOn.Value then 1 else 0

                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v677 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v679 = n7

                                                            v677.maxTorque = new * v679 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v675
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v664 = n8

                                                        if v664 == -1 then
                                                            local v680 = n3

                                                            v664 = v680 - v1.IdleThrottle

                                                            if v664 == 0 then
                                                                v664 = false

                                                                for _, v681 in pairs(t1) do
                                                                    if v681 == child then
                                                                        v664 = true
                                                                    end
                                                                end

                                                                if v664 then
                                                                    v680 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v683 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v685 = n7

                                                                    v683.maxTorque = new * v685 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v680
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v680 = v5

                                                                if v680 == "Auto" then
                                                                    v680 = n8

                                                                    if v680 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v680 = child["#AV"]

                                                                local v687 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v686 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v680.maxTorque = Vector3.new(v687, v686, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v688 = v5

                                                            if v688 == "Auto" then
                                                                v688 = n8

                                                                if v688 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v688 = child["#AV"]

                                                            local v690 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v689 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v688.maxTorque = Vector3.new(v690, v689, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v664 = n8

                                                    if v664 == -1 then
                                                        local v691 = n3

                                                        v664 = v691 - v1.IdleThrottle

                                                        if v664 == 0 then
                                                            v664 = false

                                                            for _, v692 in pairs(t1) do
                                                                if v692 == child then
                                                                    v664 = true
                                                                end
                                                            end

                                                            if v664 then
                                                                v691 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v694 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v696 = n7

                                                                v694.maxTorque = new * v696 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v691
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v691 = v5

                                                            if v691 == "Auto" then
                                                                v691 = n8

                                                                if v691 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v691 = child["#AV"]

                                                            local v698 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v697 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v691.maxTorque = Vector3.new(v698, v697, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v699 = v5

                                                        if v699 == "Auto" then
                                                            v699 = n8

                                                            if v699 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v699 = child["#AV"]

                                                        local v701 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v700 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v699.maxTorque = Vector3.new(v701, v700, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v102 = n4

                                                local v702 = v5

                                                if v702 == "Auto" then
                                                    v702 = n8

                                                    if v702 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v702 = child["#AV"]

                                                local v704 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v703 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v702.maxTorque = Vector3.new(v704, v703, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v664 = v5

                                        if v664 == "Auto" then
                                            v664 = n8

                                            if v664 > -1 then
                                                v664 = n4

                                                if v664 == 0 then
                                                    v664 = false

                                                    for _, v705 in pairs(t1) do
                                                        if v705 == child then
                                                            v664 = true
                                                        end
                                                    end

                                                    if v664 then
                                                        local v706 = if script.Parent.IsOn.Value then 1 else 0

                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v708 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v710 = n7

                                                        v708.maxTorque = new * v710 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v706
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v664 = n8

                                                    if v664 == -1 then
                                                        local v711 = n3

                                                        v664 = v711 - v1.IdleThrottle

                                                        if v664 == 0 then
                                                            v664 = false

                                                            for _, v712 in pairs(t1) do
                                                                if v712 == child then
                                                                    v664 = true
                                                                end
                                                            end

                                                            if v664 then
                                                                v711 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v714 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v716 = n7

                                                                v714.maxTorque = new * v716 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v711
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v711 = v5

                                                            if v711 == "Auto" then
                                                                v711 = n8

                                                                if v711 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v711 = child["#AV"]

                                                            local v718 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v717 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v711.maxTorque = Vector3.new(v718, v717, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v719 = v5

                                                        if v719 == "Auto" then
                                                            v719 = n8

                                                            if v719 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v719 = child["#AV"]

                                                        local v721 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v720 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v719.maxTorque = Vector3.new(v721, v720, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v664 = n8

                                                if v664 == -1 then
                                                    local v722 = n3

                                                    v664 = v722 - v1.IdleThrottle

                                                    if v664 == 0 then
                                                        v664 = false

                                                        for _, v723 in pairs(t1) do
                                                            if v723 == child then
                                                                v664 = true
                                                            end
                                                        end

                                                        if v664 then
                                                            v722 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v725 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v727 = n7

                                                            v725.maxTorque = new * v727 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v722
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v722 = v5

                                                        if v722 == "Auto" then
                                                            v722 = n8

                                                            if v722 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v722 = child["#AV"]

                                                        local v729 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v728 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v722.maxTorque = Vector3.new(v729, v728, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v730 = v5

                                                    if v730 == "Auto" then
                                                        v730 = n8

                                                        if v730 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v730 = child["#AV"]

                                                    local v732 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v731 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v730.maxTorque = Vector3.new(v732, v731, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v102 = n4

                                            local v733 = v5

                                            if v733 == "Auto" then
                                                v733 = n8

                                                if v733 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v733 = child["#AV"]

                                            local v735 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v734 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v733.maxTorque = Vector3.new(v735, v734, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                end
                            end
                        else
                            v664 = v5

                            if v664 == "Manual" then
                                v664 = n4

                                if v664 == 0 then
                                    v664 = false

                                    for _, v736 in pairs(t1) do
                                        if v736 == child then
                                            v664 = true
                                        end
                                    end

                                    if v664 then
                                        local v737 = if script.Parent.IsOn.Value then 1 else 0

                                        v104 = n3
                                        v86 = v5

                                        if v86 == "Auto" then
                                            v86 = n8

                                            if v86 == -1 then
                                                v104 = n4
                                            end
                                        end

                                        v106 = v10

                                        if v106 then
                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                            v103 = math.abs(v105) - v1.TCSThreshold
                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                        else
                                            v86 = 1
                                        end

                                        v11 = v86 < 1
                                        v106 = if n8 == -1 then -1 else 1

                                        local v739 = child["#AV"]

                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                        local v741 = n7

                                        v739.maxTorque = new * v741 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v737
                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                    else
                                        child["#AV"].maxTorque = Vector3.new()
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                else
                                    v664 = v5

                                    if v664 == "Auto" then
                                        v664 = n8

                                        if v664 > -1 then
                                            v664 = n4

                                            if v664 == 0 then
                                                v664 = false

                                                for _, v742 in pairs(t1) do
                                                    if v742 == child then
                                                        v664 = true
                                                    end
                                                end

                                                if v664 then
                                                    local v743 = if script.Parent.IsOn.Value then 1 else 0

                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v745 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v747 = n7

                                                    v745.maxTorque = new * v747 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v743
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v664 = n8

                                                if v664 == -1 then
                                                    local v748 = n3

                                                    v664 = v748 - v1.IdleThrottle

                                                    if v664 == 0 then
                                                        v664 = false

                                                        for _, v749 in pairs(t1) do
                                                            if v749 == child then
                                                                v664 = true
                                                            end
                                                        end

                                                        if v664 then
                                                            v748 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v751 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v753 = n7

                                                            v751.maxTorque = new * v753 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v748
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v748 = v5

                                                        if v748 == "Auto" then
                                                            v748 = n8

                                                            if v748 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v748 = child["#AV"]

                                                        local v755 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v754 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v748.maxTorque = Vector3.new(v755, v754, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v756 = v5

                                                    if v756 == "Auto" then
                                                        v756 = n8

                                                        if v756 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v756 = child["#AV"]

                                                    local v758 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v757 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v756.maxTorque = Vector3.new(v758, v757, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v664 = n8

                                            if v664 == -1 then
                                                local v759 = n3

                                                v664 = v759 - v1.IdleThrottle

                                                if v664 == 0 then
                                                    v664 = false

                                                    for _, v760 in pairs(t1) do
                                                        if v760 == child then
                                                            v664 = true
                                                        end
                                                    end

                                                    if v664 then
                                                        v759 = if script.Parent.IsOn.Value then 1 else 0
                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v762 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v764 = n7

                                                        v762.maxTorque = new * v764 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v759
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4
                                                    v759 = v5

                                                    if v759 == "Auto" then
                                                        v759 = n8

                                                        if v759 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v759 = child["#AV"]

                                                    local v766 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v765 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v759.maxTorque = Vector3.new(v766, v765, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4

                                                local v767 = v5

                                                if v767 == "Auto" then
                                                    v767 = n8

                                                    if v767 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v767 = child["#AV"]

                                                local v769 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v768 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v767.maxTorque = Vector3.new(v769, v768, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v102 = n4

                                        local v770 = v5

                                        if v770 == "Auto" then
                                            v770 = n8

                                            if v770 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v770 = child["#AV"]

                                        local v772 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v771 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v770.maxTorque = Vector3.new(v772, v771, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                end
                            else
                                v664 = v5

                                if v664 == "Auto" then
                                    v664 = n8

                                    if v664 > -1 then
                                        v664 = n4

                                        if v664 == 0 then
                                            v664 = false

                                            for _, v773 in pairs(t1) do
                                                if v773 == child then
                                                    v664 = true
                                                end
                                            end

                                            if v664 then
                                                local v774 = if script.Parent.IsOn.Value then 1 else 0

                                                v104 = n3
                                                v86 = v5

                                                if v86 == "Auto" then
                                                    v86 = n8

                                                    if v86 == -1 then
                                                        v104 = n4
                                                    end
                                                end

                                                v106 = v10

                                                if v106 then
                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                else
                                                    v86 = 1
                                                end

                                                v11 = v86 < 1
                                                v106 = if n8 == -1 then -1 else 1

                                                local v776 = child["#AV"]

                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                local v778 = n7

                                                v776.maxTorque = new * v778 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v774
                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                            else
                                                child["#AV"].maxTorque = Vector3.new()
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v664 = n8

                                            if v664 == -1 then
                                                local v779 = n3

                                                v664 = v779 - v1.IdleThrottle

                                                if v664 == 0 then
                                                    v664 = false

                                                    for _, v780 in pairs(t1) do
                                                        if v780 == child then
                                                            v664 = true
                                                        end
                                                    end

                                                    if v664 then
                                                        v779 = if script.Parent.IsOn.Value then 1 else 0
                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v782 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v784 = n7

                                                        v782.maxTorque = new * v784 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v779
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4
                                                    v779 = v5

                                                    if v779 == "Auto" then
                                                        v779 = n8

                                                        if v779 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v779 = child["#AV"]

                                                    local v786 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v785 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v779.maxTorque = Vector3.new(v786, v785, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4

                                                local v787 = v5

                                                if v787 == "Auto" then
                                                    v787 = n8

                                                    if v787 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v787 = child["#AV"]

                                                local v789 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v788 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v787.maxTorque = Vector3.new(v789, v788, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v664 = n8

                                        if v664 == -1 then
                                            local v790 = n3

                                            v664 = v790 - v1.IdleThrottle

                                            if v664 == 0 then
                                                v664 = false

                                                for _, v791 in pairs(t1) do
                                                    if v791 == child then
                                                        v664 = true
                                                    end
                                                end

                                                if v664 then
                                                    v790 = if script.Parent.IsOn.Value then 1 else 0
                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v793 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v795 = n7

                                                    v793.maxTorque = new * v795 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v790
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4
                                                v790 = v5

                                                if v790 == "Auto" then
                                                    v790 = n8

                                                    if v790 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v790 = child["#AV"]

                                                local v797 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v796 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v790.maxTorque = Vector3.new(v797, v796, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v102 = n4

                                            local v798 = v5

                                            if v798 == "Auto" then
                                                v798 = n8

                                                if v798 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v798 = child["#AV"]

                                            local v800 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v799 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v798.maxTorque = Vector3.new(v800, v799, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                else
                                    v102 = n4

                                    local v801 = v5

                                    if v801 == "Auto" then
                                        v801 = n8

                                        if v801 == -1 then
                                            v102 = n3
                                        end
                                    end

                                    v801 = child["#AV"]

                                    local v803 = math.abs(lookVector.x)

                                    v85 = lookVector.y

                                    local v802 = math.abs(v85)

                                    v101 = lookVector.z
                                    v85 = math.abs(v101)
                                    v801.maxTorque = Vector3.new(v803, v802, v85) * v1.BrakeForce * v102
                                    child["#AV"].angularvelocity = Vector3.new()
                                end
                            end
                        end
                    end
                else
                    v664 = child.Name

                    if v664 == "RL" then
                        v664 = Value.DriveSeat.Velocity.Magnitude

                        if v664 >= 20 then
                            v102 = child["#AV"]
                            v106 = lookVector.x
                            v86 = math.abs(v106)
                            v106 = math.abs(lookVector.y)
                            v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                            child["#AV"].angularvelocity = Vector3.new()
                        else
                            v664 = v1.Config

                            if v664 == "FWD" then
                                v664 = child.Name

                                if v664 == "RR" then
                                    v102 = child["#AV"]
                                    v106 = lookVector.x
                                    v86 = math.abs(v106)
                                    v106 = math.abs(lookVector.y)
                                    v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                    child["#AV"].angularvelocity = Vector3.new()
                                else
                                    v664 = child.Name

                                    if v664 == "RL" then
                                        v102 = child["#AV"]
                                        v106 = lookVector.x
                                        v86 = math.abs(v106)
                                        v106 = math.abs(lookVector.y)
                                        v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                        child["#AV"].angularvelocity = Vector3.new()
                                    else
                                        v664 = v5

                                        if v664 == "Manual" then
                                            v664 = n4

                                            if v664 == 0 then
                                                v664 = false

                                                for _, v807 in pairs(t1) do
                                                    if v807 == child then
                                                        v664 = true
                                                    end
                                                end

                                                if v664 then
                                                    local v808 = if script.Parent.IsOn.Value then 1 else 0

                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v810 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v812 = n7

                                                    v810.maxTorque = new * v812 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v808
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v664 = v5

                                                if v664 == "Auto" then
                                                    v664 = n8

                                                    if v664 > -1 then
                                                        v664 = n4

                                                        if v664 == 0 then
                                                            v664 = false

                                                            for _, v813 in pairs(t1) do
                                                                if v813 == child then
                                                                    v664 = true
                                                                end
                                                            end

                                                            if v664 then
                                                                local v814 = if script.Parent.IsOn.Value then 1 else 0

                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v816 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v818 = n7

                                                                v816.maxTorque = new * v818 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v814
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v664 = n8

                                                            if v664 == -1 then
                                                                local v819 = n3

                                                                v664 = v819 - v1.IdleThrottle

                                                                if v664 == 0 then
                                                                    v664 = false

                                                                    for _, v820 in pairs(t1) do
                                                                        if v820 == child then
                                                                            v664 = true
                                                                        end
                                                                    end

                                                                    if v664 then
                                                                        v819 = if script.Parent.IsOn.Value then 1 else 0
                                                                        v104 = n3
                                                                        v86 = v5

                                                                        if v86 == "Auto" then
                                                                            v86 = n8

                                                                            if v86 == -1 then
                                                                                v104 = n4
                                                                            end
                                                                        end

                                                                        v106 = v10

                                                                        if v106 then
                                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                        else
                                                                            v86 = 1
                                                                        end

                                                                        v11 = v86 < 1
                                                                        v106 = if n8 == -1 then -1 else 1

                                                                        local v822 = child["#AV"]

                                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                        local v824 = n7

                                                                        v822.maxTorque = new * v824 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v819
                                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                    else
                                                                        child["#AV"].maxTorque = Vector3.new()
                                                                        child["#AV"].angularvelocity = Vector3.new()
                                                                    end
                                                                else
                                                                    v102 = n4
                                                                    v819 = v5

                                                                    if v819 == "Auto" then
                                                                        v819 = n8

                                                                        if v819 == -1 then
                                                                            v102 = n3
                                                                        end
                                                                    end

                                                                    v819 = child["#AV"]

                                                                    local v826 = math.abs(lookVector.x)

                                                                    v85 = lookVector.y

                                                                    local v825 = math.abs(v85)

                                                                    v101 = lookVector.z
                                                                    v85 = math.abs(v101)
                                                                    v819.maxTorque = Vector3.new(v826, v825, v85) * v1.BrakeForce * v102
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4

                                                                local v827 = v5

                                                                if v827 == "Auto" then
                                                                    v827 = n8

                                                                    if v827 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v827 = child["#AV"]

                                                                local v829 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v828 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v827.maxTorque = Vector3.new(v829, v828, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        end
                                                    else
                                                        v664 = n8

                                                        if v664 == -1 then
                                                            local v830 = n3

                                                            v664 = v830 - v1.IdleThrottle

                                                            if v664 == 0 then
                                                                v664 = false

                                                                for _, v831 in pairs(t1) do
                                                                    if v831 == child then
                                                                        v664 = true
                                                                    end
                                                                end

                                                                if v664 then
                                                                    v830 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v833 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v835 = n7

                                                                    v833.maxTorque = new * v835 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v830
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v830 = v5

                                                                if v830 == "Auto" then
                                                                    v830 = n8

                                                                    if v830 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v830 = child["#AV"]

                                                                local v837 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v836 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v830.maxTorque = Vector3.new(v837, v836, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v838 = v5

                                                            if v838 == "Auto" then
                                                                v838 = n8

                                                                if v838 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v838 = child["#AV"]

                                                            local v840 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v839 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v838.maxTorque = Vector3.new(v840, v839, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v102 = n4

                                                    local v841 = v5

                                                    if v841 == "Auto" then
                                                        v841 = n8

                                                        if v841 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v841 = child["#AV"]

                                                    local v843 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v842 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v841.maxTorque = Vector3.new(v843, v842, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v664 = v5

                                            if v664 == "Auto" then
                                                v664 = n8

                                                if v664 > -1 then
                                                    v664 = n4

                                                    if v664 == 0 then
                                                        v664 = false

                                                        for _, v844 in pairs(t1) do
                                                            if v844 == child then
                                                                v664 = true
                                                            end
                                                        end

                                                        if v664 then
                                                            local v845 = if script.Parent.IsOn.Value then 1 else 0

                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v847 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v849 = n7

                                                            v847.maxTorque = new * v849 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v845
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v664 = n8

                                                        if v664 == -1 then
                                                            local v850 = n3

                                                            v664 = v850 - v1.IdleThrottle

                                                            if v664 == 0 then
                                                                v664 = false

                                                                for _, v851 in pairs(t1) do
                                                                    if v851 == child then
                                                                        v664 = true
                                                                    end
                                                                end

                                                                if v664 then
                                                                    v850 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v853 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v855 = n7

                                                                    v853.maxTorque = new * v855 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v850
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v850 = v5

                                                                if v850 == "Auto" then
                                                                    v850 = n8

                                                                    if v850 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v850 = child["#AV"]

                                                                local v857 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v856 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v850.maxTorque = Vector3.new(v857, v856, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v858 = v5

                                                            if v858 == "Auto" then
                                                                v858 = n8

                                                                if v858 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v858 = child["#AV"]

                                                            local v860 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v859 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v858.maxTorque = Vector3.new(v860, v859, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v664 = n8

                                                    if v664 == -1 then
                                                        local v861 = n3

                                                        v664 = v861 - v1.IdleThrottle

                                                        if v664 == 0 then
                                                            v664 = false

                                                            for _, v862 in pairs(t1) do
                                                                if v862 == child then
                                                                    v664 = true
                                                                end
                                                            end

                                                            if v664 then
                                                                v861 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v864 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v866 = n7

                                                                v864.maxTorque = new * v866 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v861
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v861 = v5

                                                            if v861 == "Auto" then
                                                                v861 = n8

                                                                if v861 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v861 = child["#AV"]

                                                            local v868 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v867 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v861.maxTorque = Vector3.new(v868, v867, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v869 = v5

                                                        if v869 == "Auto" then
                                                            v869 = n8

                                                            if v869 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v869 = child["#AV"]

                                                        local v871 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v870 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v869.maxTorque = Vector3.new(v871, v870, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v102 = n4

                                                local v872 = v5

                                                if v872 == "Auto" then
                                                    v872 = n8

                                                    if v872 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v872 = child["#AV"]

                                                local v874 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v873 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v872.maxTorque = Vector3.new(v874, v873, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    end
                                end
                            else
                                v664 = v5

                                if v664 == "Manual" then
                                    v664 = n4

                                    if v664 == 0 then
                                        v664 = false

                                        for _, v875 in pairs(t1) do
                                            if v875 == child then
                                                v664 = true
                                            end
                                        end

                                        if v664 then
                                            local v876 = if script.Parent.IsOn.Value then 1 else 0

                                            v104 = n3
                                            v86 = v5

                                            if v86 == "Auto" then
                                                v86 = n8

                                                if v86 == -1 then
                                                    v104 = n4
                                                end
                                            end

                                            v106 = v10

                                            if v106 then
                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                            else
                                                v86 = 1
                                            end

                                            v11 = v86 < 1
                                            v106 = if n8 == -1 then -1 else 1

                                            local v878 = child["#AV"]

                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                            local v880 = n7

                                            v878.maxTorque = new * v880 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v876
                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                        else
                                            child["#AV"].maxTorque = Vector3.new()
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    else
                                        v664 = v5

                                        if v664 == "Auto" then
                                            v664 = n8

                                            if v664 > -1 then
                                                v664 = n4

                                                if v664 == 0 then
                                                    v664 = false

                                                    for _, v881 in pairs(t1) do
                                                        if v881 == child then
                                                            v664 = true
                                                        end
                                                    end

                                                    if v664 then
                                                        local v882 = if script.Parent.IsOn.Value then 1 else 0

                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v884 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v886 = n7

                                                        v884.maxTorque = new * v886 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v882
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v664 = n8

                                                    if v664 == -1 then
                                                        local v887 = n3

                                                        v664 = v887 - v1.IdleThrottle

                                                        if v664 == 0 then
                                                            v664 = false

                                                            for _, v888 in pairs(t1) do
                                                                if v888 == child then
                                                                    v664 = true
                                                                end
                                                            end

                                                            if v664 then
                                                                v887 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v890 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v892 = n7

                                                                v890.maxTorque = new * v892 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v887
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v887 = v5

                                                            if v887 == "Auto" then
                                                                v887 = n8

                                                                if v887 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v887 = child["#AV"]

                                                            local v894 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v893 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v887.maxTorque = Vector3.new(v894, v893, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v895 = v5

                                                        if v895 == "Auto" then
                                                            v895 = n8

                                                            if v895 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v895 = child["#AV"]

                                                        local v897 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v896 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v895.maxTorque = Vector3.new(v897, v896, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v664 = n8

                                                if v664 == -1 then
                                                    local v898 = n3

                                                    v664 = v898 - v1.IdleThrottle

                                                    if v664 == 0 then
                                                        v664 = false

                                                        for _, v899 in pairs(t1) do
                                                            if v899 == child then
                                                                v664 = true
                                                            end
                                                        end

                                                        if v664 then
                                                            v898 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v901 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v903 = n7

                                                            v901.maxTorque = new * v903 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v898
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v898 = v5

                                                        if v898 == "Auto" then
                                                            v898 = n8

                                                            if v898 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v898 = child["#AV"]

                                                        local v905 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v904 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v898.maxTorque = Vector3.new(v905, v904, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v906 = v5

                                                    if v906 == "Auto" then
                                                        v906 = n8

                                                        if v906 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v906 = child["#AV"]

                                                    local v908 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v907 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v906.maxTorque = Vector3.new(v908, v907, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v102 = n4

                                            local v909 = v5

                                            if v909 == "Auto" then
                                                v909 = n8

                                                if v909 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v909 = child["#AV"]

                                            local v911 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v910 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v909.maxTorque = Vector3.new(v911, v910, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                else
                                    v664 = v5

                                    if v664 == "Auto" then
                                        v664 = n8

                                        if v664 > -1 then
                                            v664 = n4

                                            if v664 == 0 then
                                                v664 = false

                                                for _, v912 in pairs(t1) do
                                                    if v912 == child then
                                                        v664 = true
                                                    end
                                                end

                                                if v664 then
                                                    local v913 = if script.Parent.IsOn.Value then 1 else 0

                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v915 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v917 = n7

                                                    v915.maxTorque = new * v917 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v913
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v664 = n8

                                                if v664 == -1 then
                                                    local v918 = n3

                                                    v664 = v918 - v1.IdleThrottle

                                                    if v664 == 0 then
                                                        v664 = false

                                                        for _, v919 in pairs(t1) do
                                                            if v919 == child then
                                                                v664 = true
                                                            end
                                                        end

                                                        if v664 then
                                                            v918 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v921 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v923 = n7

                                                            v921.maxTorque = new * v923 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v918
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v918 = v5

                                                        if v918 == "Auto" then
                                                            v918 = n8

                                                            if v918 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v918 = child["#AV"]

                                                        local v925 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v924 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v918.maxTorque = Vector3.new(v925, v924, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v926 = v5

                                                    if v926 == "Auto" then
                                                        v926 = n8

                                                        if v926 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v926 = child["#AV"]

                                                    local v928 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v927 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v926.maxTorque = Vector3.new(v928, v927, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v664 = n8

                                            if v664 == -1 then
                                                local v929 = n3

                                                v664 = v929 - v1.IdleThrottle

                                                if v664 == 0 then
                                                    v664 = false

                                                    for _, v930 in pairs(t1) do
                                                        if v930 == child then
                                                            v664 = true
                                                        end
                                                    end

                                                    if v664 then
                                                        v929 = if script.Parent.IsOn.Value then 1 else 0
                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v932 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v934 = n7

                                                        v932.maxTorque = new * v934 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v929
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4
                                                    v929 = v5

                                                    if v929 == "Auto" then
                                                        v929 = n8

                                                        if v929 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v929 = child["#AV"]

                                                    local v936 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v935 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v929.maxTorque = Vector3.new(v936, v935, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4

                                                local v937 = v5

                                                if v937 == "Auto" then
                                                    v937 = n8

                                                    if v937 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v937 = child["#AV"]

                                                local v939 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v938 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v937.maxTorque = Vector3.new(v939, v938, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v102 = n4

                                        local v940 = v5

                                        if v940 == "Auto" then
                                            v940 = n8

                                            if v940 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v940 = child["#AV"]

                                        local v942 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v941 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v940.maxTorque = Vector3.new(v942, v941, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                end
                            end
                        end
                    else
                        v664 = v1.Config

                        if v664 == "FWD" then
                            v664 = child.Name

                            if v664 == "RR" then
                                v102 = child["#AV"]
                                v106 = lookVector.x
                                v86 = math.abs(v106)
                                v106 = math.abs(lookVector.y)
                                v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                child["#AV"].angularvelocity = Vector3.new()
                            else
                                v664 = child.Name

                                if v664 == "RL" then
                                    v102 = child["#AV"]
                                    v106 = lookVector.x
                                    v86 = math.abs(v106)
                                    v106 = math.abs(lookVector.y)
                                    v102.maxTorque = Vector3.new(v86, v106, (math.abs(lookVector.z))) * v1.PBrakeForce
                                    child["#AV"].angularvelocity = Vector3.new()
                                else
                                    v664 = v5

                                    if v664 == "Manual" then
                                        v664 = n4

                                        if v664 == 0 then
                                            v664 = false

                                            for _, v945 in pairs(t1) do
                                                if v945 == child then
                                                    v664 = true
                                                end
                                            end

                                            if v664 then
                                                local v946 = if script.Parent.IsOn.Value then 1 else 0

                                                v104 = n3
                                                v86 = v5

                                                if v86 == "Auto" then
                                                    v86 = n8

                                                    if v86 == -1 then
                                                        v104 = n4
                                                    end
                                                end

                                                v106 = v10

                                                if v106 then
                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                else
                                                    v86 = 1
                                                end

                                                v11 = v86 < 1
                                                v106 = if n8 == -1 then -1 else 1

                                                local v948 = child["#AV"]

                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                local v950 = n7

                                                v948.maxTorque = new * v950 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v946
                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                            else
                                                child["#AV"].maxTorque = Vector3.new()
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v664 = v5

                                            if v664 == "Auto" then
                                                v664 = n8

                                                if v664 > -1 then
                                                    v664 = n4

                                                    if v664 == 0 then
                                                        v664 = false

                                                        for _, v951 in pairs(t1) do
                                                            if v951 == child then
                                                                v664 = true
                                                            end
                                                        end

                                                        if v664 then
                                                            local v952 = if script.Parent.IsOn.Value then 1 else 0

                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v954 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v956 = n7

                                                            v954.maxTorque = new * v956 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v952
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v664 = n8

                                                        if v664 == -1 then
                                                            local v957 = n3

                                                            v664 = v957 - v1.IdleThrottle

                                                            if v664 == 0 then
                                                                v664 = false

                                                                for _, v958 in pairs(t1) do
                                                                    if v958 == child then
                                                                        v664 = true
                                                                    end
                                                                end

                                                                if v664 then
                                                                    v957 = if script.Parent.IsOn.Value then 1 else 0
                                                                    v104 = n3
                                                                    v86 = v5

                                                                    if v86 == "Auto" then
                                                                        v86 = n8

                                                                        if v86 == -1 then
                                                                            v104 = n4
                                                                        end
                                                                    end

                                                                    v106 = v10

                                                                    if v106 then
                                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                    else
                                                                        v86 = 1
                                                                    end

                                                                    v11 = v86 < 1
                                                                    v106 = if n8 == -1 then -1 else 1

                                                                    local v960 = child["#AV"]

                                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                    local v962 = n7

                                                                    v960.maxTorque = new * v962 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v957
                                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                                else
                                                                    child["#AV"].maxTorque = Vector3.new()
                                                                    child["#AV"].angularvelocity = Vector3.new()
                                                                end
                                                            else
                                                                v102 = n4
                                                                v957 = v5

                                                                if v957 == "Auto" then
                                                                    v957 = n8

                                                                    if v957 == -1 then
                                                                        v102 = n3
                                                                    end
                                                                end

                                                                v957 = child["#AV"]

                                                                local v964 = math.abs(lookVector.x)

                                                                v85 = lookVector.y

                                                                local v963 = math.abs(v85)

                                                                v101 = lookVector.z
                                                                v85 = math.abs(v101)
                                                                v957.maxTorque = Vector3.new(v964, v963, v85) * v1.BrakeForce * v102
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4

                                                            local v965 = v5

                                                            if v965 == "Auto" then
                                                                v965 = n8

                                                                if v965 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v965 = child["#AV"]

                                                            local v967 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v966 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v965.maxTorque = Vector3.new(v967, v966, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    end
                                                else
                                                    v664 = n8

                                                    if v664 == -1 then
                                                        local v968 = n3

                                                        v664 = v968 - v1.IdleThrottle

                                                        if v664 == 0 then
                                                            v664 = false

                                                            for _, v969 in pairs(t1) do
                                                                if v969 == child then
                                                                    v664 = true
                                                                end
                                                            end

                                                            if v664 then
                                                                v968 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v971 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v973 = n7

                                                                v971.maxTorque = new * v973 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v968
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v968 = v5

                                                            if v968 == "Auto" then
                                                                v968 = n8

                                                                if v968 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v968 = child["#AV"]

                                                            local v975 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v974 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v968.maxTorque = Vector3.new(v975, v974, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v976 = v5

                                                        if v976 == "Auto" then
                                                            v976 = n8

                                                            if v976 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v976 = child["#AV"]

                                                        local v978 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v977 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v976.maxTorque = Vector3.new(v978, v977, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v102 = n4

                                                local v979 = v5

                                                if v979 == "Auto" then
                                                    v979 = n8

                                                    if v979 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v979 = child["#AV"]

                                                local v981 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v980 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v979.maxTorque = Vector3.new(v981, v980, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v664 = v5

                                        if v664 == "Auto" then
                                            v664 = n8

                                            if v664 > -1 then
                                                v664 = n4

                                                if v664 == 0 then
                                                    v664 = false

                                                    for _, v982 in pairs(t1) do
                                                        if v982 == child then
                                                            v664 = true
                                                        end
                                                    end

                                                    if v664 then
                                                        local v983 = if script.Parent.IsOn.Value then 1 else 0

                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v985 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v987 = n7

                                                        v985.maxTorque = new * v987 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v983
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v664 = n8

                                                    if v664 == -1 then
                                                        local v988 = n3

                                                        v664 = v988 - v1.IdleThrottle

                                                        if v664 == 0 then
                                                            v664 = false

                                                            for _, v989 in pairs(t1) do
                                                                if v989 == child then
                                                                    v664 = true
                                                                end
                                                            end

                                                            if v664 then
                                                                v988 = if script.Parent.IsOn.Value then 1 else 0
                                                                v104 = n3
                                                                v86 = v5

                                                                if v86 == "Auto" then
                                                                    v86 = n8

                                                                    if v86 == -1 then
                                                                        v104 = n4
                                                                    end
                                                                end

                                                                v106 = v10

                                                                if v106 then
                                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                                else
                                                                    v86 = 1
                                                                end

                                                                v11 = v86 < 1
                                                                v106 = if n8 == -1 then -1 else 1

                                                                local v991 = child["#AV"]

                                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                                local v993 = n7

                                                                v991.maxTorque = new * v993 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v988
                                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                            else
                                                                child["#AV"].maxTorque = Vector3.new()
                                                                child["#AV"].angularvelocity = Vector3.new()
                                                            end
                                                        else
                                                            v102 = n4
                                                            v988 = v5

                                                            if v988 == "Auto" then
                                                                v988 = n8

                                                                if v988 == -1 then
                                                                    v102 = n3
                                                                end
                                                            end

                                                            v988 = child["#AV"]

                                                            local v995 = math.abs(lookVector.x)

                                                            v85 = lookVector.y

                                                            local v994 = math.abs(v85)

                                                            v101 = lookVector.z
                                                            v85 = math.abs(v101)
                                                            v988.maxTorque = Vector3.new(v995, v994, v85) * v1.BrakeForce * v102
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4

                                                        local v996 = v5

                                                        if v996 == "Auto" then
                                                            v996 = n8

                                                            if v996 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v996 = child["#AV"]

                                                        local v998 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v997 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v996.maxTorque = Vector3.new(v998, v997, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                end
                                            else
                                                v664 = n8

                                                if v664 == -1 then
                                                    local v999 = n3

                                                    v664 = v999 - v1.IdleThrottle

                                                    if v664 == 0 then
                                                        v664 = false

                                                        for _, v1000 in pairs(t1) do
                                                            if v1000 == child then
                                                                v664 = true
                                                            end
                                                        end

                                                        if v664 then
                                                            v999 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v1002 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v1004 = n7

                                                            v1002.maxTorque = new * v1004 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v999
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v999 = v5

                                                        if v999 == "Auto" then
                                                            v999 = n8

                                                            if v999 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v999 = child["#AV"]

                                                        local v1006 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v1005 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v999.maxTorque = Vector3.new(v1006, v1005, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v1007 = v5

                                                    if v1007 == "Auto" then
                                                        v1007 = n8

                                                        if v1007 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v1007 = child["#AV"]

                                                    local v1009 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v1008 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v1007.maxTorque = Vector3.new(v1009, v1008, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v102 = n4

                                            local v1010 = v5

                                            if v1010 == "Auto" then
                                                v1010 = n8

                                                if v1010 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v1010 = child["#AV"]

                                            local v1012 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v1011 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v1010.maxTorque = Vector3.new(v1012, v1011, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                end
                            end
                        else
                            v664 = v5

                            if v664 == "Manual" then
                                v664 = n4

                                if v664 == 0 then
                                    v664 = false

                                    for _, v1013 in pairs(t1) do
                                        if v1013 == child then
                                            v664 = true
                                        end
                                    end

                                    if v664 then
                                        local v1014 = if script.Parent.IsOn.Value then 1 else 0

                                        v104 = n3
                                        v86 = v5

                                        if v86 == "Auto" then
                                            v86 = n8

                                            if v86 == -1 then
                                                v104 = n4
                                            end
                                        end

                                        v106 = v10

                                        if v106 then
                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                            v103 = math.abs(v105) - v1.TCSThreshold
                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                        else
                                            v86 = 1
                                        end

                                        v11 = v86 < 1
                                        v106 = if n8 == -1 then -1 else 1

                                        local v1016 = child["#AV"]

                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                        local v1018 = n7

                                        v1016.maxTorque = new * v1018 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1014
                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                    else
                                        child["#AV"].maxTorque = Vector3.new()
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                else
                                    v664 = v5

                                    if v664 == "Auto" then
                                        v664 = n8

                                        if v664 > -1 then
                                            v664 = n4

                                            if v664 == 0 then
                                                v664 = false

                                                for _, v1019 in pairs(t1) do
                                                    if v1019 == child then
                                                        v664 = true
                                                    end
                                                end

                                                if v664 then
                                                    local v1020 = if script.Parent.IsOn.Value then 1 else 0

                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v1022 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v1024 = n7

                                                    v1022.maxTorque = new * v1024 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1020
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v664 = n8

                                                if v664 == -1 then
                                                    local v1025 = n3

                                                    v664 = v1025 - v1.IdleThrottle

                                                    if v664 == 0 then
                                                        v664 = false

                                                        for _, v1026 in pairs(t1) do
                                                            if v1026 == child then
                                                                v664 = true
                                                            end
                                                        end

                                                        if v664 then
                                                            v1025 = if script.Parent.IsOn.Value then 1 else 0
                                                            v104 = n3
                                                            v86 = v5

                                                            if v86 == "Auto" then
                                                                v86 = n8

                                                                if v86 == -1 then
                                                                    v104 = n4
                                                                end
                                                            end

                                                            v106 = v10

                                                            if v106 then
                                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                            else
                                                                v86 = 1
                                                            end

                                                            v11 = v86 < 1
                                                            v106 = if n8 == -1 then -1 else 1

                                                            local v1028 = child["#AV"]

                                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                            local v1030 = n7

                                                            v1028.maxTorque = new * v1030 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1025
                                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                        else
                                                            child["#AV"].maxTorque = Vector3.new()
                                                            child["#AV"].angularvelocity = Vector3.new()
                                                        end
                                                    else
                                                        v102 = n4
                                                        v1025 = v5

                                                        if v1025 == "Auto" then
                                                            v1025 = n8

                                                            if v1025 == -1 then
                                                                v102 = n3
                                                            end
                                                        end

                                                        v1025 = child["#AV"]

                                                        local v1032 = math.abs(lookVector.x)

                                                        v85 = lookVector.y

                                                        local v1031 = math.abs(v85)

                                                        v101 = lookVector.z
                                                        v85 = math.abs(v101)
                                                        v1025.maxTorque = Vector3.new(v1032, v1031, v85) * v1.BrakeForce * v102
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4

                                                    local v1033 = v5

                                                    if v1033 == "Auto" then
                                                        v1033 = n8

                                                        if v1033 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v1033 = child["#AV"]

                                                    local v1035 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v1034 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v1033.maxTorque = Vector3.new(v1035, v1034, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            end
                                        else
                                            v664 = n8

                                            if v664 == -1 then
                                                local v1036 = n3

                                                v664 = v1036 - v1.IdleThrottle

                                                if v664 == 0 then
                                                    v664 = false

                                                    for _, v1037 in pairs(t1) do
                                                        if v1037 == child then
                                                            v664 = true
                                                        end
                                                    end

                                                    if v664 then
                                                        v1036 = if script.Parent.IsOn.Value then 1 else 0
                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v1039 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v1041 = n7

                                                        v1039.maxTorque = new * v1041 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1036
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4
                                                    v1036 = v5

                                                    if v1036 == "Auto" then
                                                        v1036 = n8

                                                        if v1036 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v1036 = child["#AV"]

                                                    local v1043 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v1042 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v1036.maxTorque = Vector3.new(v1043, v1042, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4

                                                local v1044 = v5

                                                if v1044 == "Auto" then
                                                    v1044 = n8

                                                    if v1044 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v1044 = child["#AV"]

                                                local v1046 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v1045 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v1044.maxTorque = Vector3.new(v1046, v1045, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v102 = n4

                                        local v1047 = v5

                                        if v1047 == "Auto" then
                                            v1047 = n8

                                            if v1047 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v1047 = child["#AV"]

                                        local v1049 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v1048 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v1047.maxTorque = Vector3.new(v1049, v1048, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                end
                            else
                                v664 = v5

                                if v664 == "Auto" then
                                    v664 = n8

                                    if v664 > -1 then
                                        v664 = n4

                                        if v664 == 0 then
                                            v664 = false

                                            for _, v1050 in pairs(t1) do
                                                if v1050 == child then
                                                    v664 = true
                                                end
                                            end

                                            if v664 then
                                                local v1051 = if script.Parent.IsOn.Value then 1 else 0

                                                v104 = n3
                                                v86 = v5

                                                if v86 == "Auto" then
                                                    v86 = n8

                                                    if v86 == -1 then
                                                        v104 = n4
                                                    end
                                                end

                                                v106 = v10

                                                if v106 then
                                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                    v103 = math.abs(v105) - v1.TCSThreshold
                                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                else
                                                    v86 = 1
                                                end

                                                v11 = v86 < 1
                                                v106 = if n8 == -1 then -1 else 1

                                                local v1053 = child["#AV"]

                                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                local v1055 = n7

                                                v1053.maxTorque = new * v1055 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1051
                                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                            else
                                                child["#AV"].maxTorque = Vector3.new()
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v664 = n8

                                            if v664 == -1 then
                                                local v1056 = n3

                                                v664 = v1056 - v1.IdleThrottle

                                                if v664 == 0 then
                                                    v664 = false

                                                    for _, v1057 in pairs(t1) do
                                                        if v1057 == child then
                                                            v664 = true
                                                        end
                                                    end

                                                    if v664 then
                                                        v1056 = if script.Parent.IsOn.Value then 1 else 0
                                                        v104 = n3
                                                        v86 = v5

                                                        if v86 == "Auto" then
                                                            v86 = n8

                                                            if v86 == -1 then
                                                                v104 = n4
                                                            end
                                                        end

                                                        v106 = v10

                                                        if v106 then
                                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                            v103 = math.abs(v105) - v1.TCSThreshold
                                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                        else
                                                            v86 = 1
                                                        end

                                                        v11 = v86 < 1
                                                        v106 = if n8 == -1 then -1 else 1

                                                        local v1059 = child["#AV"]

                                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                        local v1061 = n7

                                                        v1059.maxTorque = new * v1061 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1056
                                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                    else
                                                        child["#AV"].maxTorque = Vector3.new()
                                                        child["#AV"].angularvelocity = Vector3.new()
                                                    end
                                                else
                                                    v102 = n4
                                                    v1056 = v5

                                                    if v1056 == "Auto" then
                                                        v1056 = n8

                                                        if v1056 == -1 then
                                                            v102 = n3
                                                        end
                                                    end

                                                    v1056 = child["#AV"]

                                                    local v1063 = math.abs(lookVector.x)

                                                    v85 = lookVector.y

                                                    local v1062 = math.abs(v85)

                                                    v101 = lookVector.z
                                                    v85 = math.abs(v101)
                                                    v1056.maxTorque = Vector3.new(v1063, v1062, v85) * v1.BrakeForce * v102
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4

                                                local v1064 = v5

                                                if v1064 == "Auto" then
                                                    v1064 = n8

                                                    if v1064 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v1064 = child["#AV"]

                                                local v1066 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v1065 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v1064.maxTorque = Vector3.new(v1066, v1065, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        end
                                    else
                                        v664 = n8

                                        if v664 == -1 then
                                            local v1067 = n3

                                            v664 = v1067 - v1.IdleThrottle

                                            if v664 == 0 then
                                                v664 = false

                                                for _, v1068 in pairs(t1) do
                                                    if v1068 == child then
                                                        v664 = true
                                                    end
                                                end

                                                if v664 then
                                                    v1067 = if script.Parent.IsOn.Value then 1 else 0
                                                    v104 = n3
                                                    v86 = v5

                                                    if v86 == "Auto" then
                                                        v86 = n8

                                                        if v86 == -1 then
                                                            v104 = n4
                                                        end
                                                    end

                                                    v106 = v10

                                                    if v106 then
                                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                        v103 = math.abs(v105) - v1.TCSThreshold
                                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                                    else
                                                        v86 = 1
                                                    end

                                                    v11 = v86 < 1
                                                    v106 = if n8 == -1 then -1 else 1

                                                    local v1070 = child["#AV"]

                                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                                    local v1072 = n7

                                                    v1070.maxTorque = new * v1072 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1067
                                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                                else
                                                    child["#AV"].maxTorque = Vector3.new()
                                                    child["#AV"].angularvelocity = Vector3.new()
                                                end
                                            else
                                                v102 = n4
                                                v1067 = v5

                                                if v1067 == "Auto" then
                                                    v1067 = n8

                                                    if v1067 == -1 then
                                                        v102 = n3
                                                    end
                                                end

                                                v1067 = child["#AV"]

                                                local v1074 = math.abs(lookVector.x)

                                                v85 = lookVector.y

                                                local v1073 = math.abs(v85)

                                                v101 = lookVector.z
                                                v85 = math.abs(v101)
                                                v1067.maxTorque = Vector3.new(v1074, v1073, v85) * v1.BrakeForce * v102
                                                child["#AV"].angularvelocity = Vector3.new()
                                            end
                                        else
                                            v102 = n4

                                            local v1075 = v5

                                            if v1075 == "Auto" then
                                                v1075 = n8

                                                if v1075 == -1 then
                                                    v102 = n3
                                                end
                                            end

                                            v1075 = child["#AV"]

                                            local v1077 = math.abs(lookVector.x)

                                            v85 = lookVector.y

                                            local v1076 = math.abs(v85)

                                            v101 = lookVector.z
                                            v85 = math.abs(v101)
                                            v1075.maxTorque = Vector3.new(v1077, v1076, v85) * v1.BrakeForce * v102
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    end
                                else
                                    v102 = n4

                                    local v1078 = v5

                                    if v1078 == "Auto" then
                                        v1078 = n8

                                        if v1078 == -1 then
                                            v102 = n3
                                        end
                                    end

                                    v1078 = child["#AV"]

                                    local v1080 = math.abs(lookVector.x)

                                    v85 = lookVector.y

                                    local v1079 = math.abs(v85)

                                    v101 = lookVector.z
                                    v85 = math.abs(v101)
                                    v1078.maxTorque = Vector3.new(v1080, v1079, v85) * v1.BrakeForce * v102
                                    child["#AV"].angularvelocity = Vector3.new()
                                end
                            end
                        end
                    end
                end
            end
        else
            local v1081 = v5

            if v1081 == "Manual" then
                v1081 = n4

                if v1081 == 0 then
                    v1081 = false

                    for _, v1082 in pairs(t1) do
                        if v1082 == child then
                            v1081 = true
                        end
                    end

                    if v1081 then
                        local v1083 = if script.Parent.IsOn.Value then 1 else 0

                        v104 = n3
                        v86 = v5

                        if v86 == "Auto" then
                            v86 = n8

                            if v86 == -1 then
                                v104 = n4
                            end
                        end

                        v106 = v10

                        if v106 then
                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                            v103 = math.abs(v105) - v1.TCSThreshold
                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                        else
                            v86 = 1
                        end

                        v11 = v86 < 1
                        v106 = if n8 == -1 then -1 else 1

                        local v1085 = child["#AV"]

                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                        local v1087 = n7

                        v1085.maxTorque = new * v1087 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1083
                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                    else
                        child["#AV"].maxTorque = Vector3.new()
                        child["#AV"].angularvelocity = Vector3.new()
                    end
                else
                    v1081 = v5

                    if v1081 == "Auto" then
                        v1081 = n8

                        if v1081 > -1 then
                            v1081 = n4

                            if v1081 == 0 then
                                v1081 = false

                                for _, v1088 in pairs(t1) do
                                    if v1088 == child then
                                        v1081 = true
                                    end
                                end

                                if v1081 then
                                    local v1089 = if script.Parent.IsOn.Value then 1 else 0

                                    v104 = n3
                                    v86 = v5

                                    if v86 == "Auto" then
                                        v86 = n8

                                        if v86 == -1 then
                                            v104 = n4
                                        end
                                    end

                                    v106 = v10

                                    if v106 then
                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                        v103 = math.abs(v105) - v1.TCSThreshold
                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                    else
                                        v86 = 1
                                    end

                                    v11 = v86 < 1
                                    v106 = if n8 == -1 then -1 else 1

                                    local v1091 = child["#AV"]

                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                    local v1093 = n7

                                    v1091.maxTorque = new * v1093 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1089
                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                else
                                    child["#AV"].maxTorque = Vector3.new()
                                    child["#AV"].angularvelocity = Vector3.new()
                                end
                            else
                                v1081 = n8

                                if v1081 == -1 then
                                    local v1094 = n3

                                    v1081 = v1094 - v1.IdleThrottle

                                    if v1081 == 0 then
                                        v1081 = false

                                        for _, v1095 in pairs(t1) do
                                            if v1095 == child then
                                                v1081 = true
                                            end
                                        end

                                        if v1081 then
                                            v1094 = if script.Parent.IsOn.Value then 1 else 0
                                            v104 = n3
                                            v86 = v5

                                            if v86 == "Auto" then
                                                v86 = n8

                                                if v86 == -1 then
                                                    v104 = n4
                                                end
                                            end

                                            v106 = v10

                                            if v106 then
                                                v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                                v103 = math.abs(v105) - v1.TCSThreshold
                                                v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                            else
                                                v86 = 1
                                            end

                                            v11 = v86 < 1
                                            v106 = if n8 == -1 then -1 else 1

                                            local v1097 = child["#AV"]

                                            new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                            local v1099 = n7

                                            v1097.maxTorque = new * v1099 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1094
                                            child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                        else
                                            child["#AV"].maxTorque = Vector3.new()
                                            child["#AV"].angularvelocity = Vector3.new()
                                        end
                                    else
                                        v102 = n4
                                        v1094 = v5

                                        if v1094 == "Auto" then
                                            v1094 = n8

                                            if v1094 == -1 then
                                                v102 = n3
                                            end
                                        end

                                        v1094 = child["#AV"]

                                        local v1101 = math.abs(lookVector.x)

                                        v85 = lookVector.y

                                        local v1100 = math.abs(v85)

                                        v101 = lookVector.z
                                        v85 = math.abs(v101)
                                        v1094.maxTorque = Vector3.new(v1101, v1100, v85) * v1.BrakeForce * v102
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                else
                                    v102 = n4

                                    local v1102 = v5

                                    if v1102 == "Auto" then
                                        v1102 = n8

                                        if v1102 == -1 then
                                            v102 = n3
                                        end
                                    end

                                    v1102 = child["#AV"]

                                    local v1104 = math.abs(lookVector.x)

                                    v85 = lookVector.y

                                    local v1103 = math.abs(v85)

                                    v101 = lookVector.z
                                    v85 = math.abs(v101)
                                    v1102.maxTorque = Vector3.new(v1104, v1103, v85) * v1.BrakeForce * v102
                                    child["#AV"].angularvelocity = Vector3.new()
                                end
                            end
                        else
                            v1081 = n8

                            if v1081 == -1 then
                                local v1105 = n3

                                v1081 = v1105 - v1.IdleThrottle

                                if v1081 == 0 then
                                    v1081 = false

                                    for _, v1106 in pairs(t1) do
                                        if v1106 == child then
                                            v1081 = true
                                        end
                                    end

                                    if v1081 then
                                        v1105 = if script.Parent.IsOn.Value then 1 else 0
                                        v104 = n3
                                        v86 = v5

                                        if v86 == "Auto" then
                                            v86 = n8

                                            if v86 == -1 then
                                                v104 = n4
                                            end
                                        end

                                        v106 = v10

                                        if v106 then
                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                            v103 = math.abs(v105) - v1.TCSThreshold
                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                        else
                                            v86 = 1
                                        end

                                        v11 = v86 < 1
                                        v106 = if n8 == -1 then -1 else 1

                                        local v1108 = child["#AV"]

                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                        local v1110 = n7

                                        v1108.maxTorque = new * v1110 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1105
                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                    else
                                        child["#AV"].maxTorque = Vector3.new()
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                else
                                    v102 = n4
                                    v1105 = v5

                                    if v1105 == "Auto" then
                                        v1105 = n8

                                        if v1105 == -1 then
                                            v102 = n3
                                        end
                                    end

                                    v1105 = child["#AV"]

                                    local v1112 = math.abs(lookVector.x)

                                    v85 = lookVector.y

                                    local v1111 = math.abs(v85)

                                    v101 = lookVector.z
                                    v85 = math.abs(v101)
                                    v1105.maxTorque = Vector3.new(v1112, v1111, v85) * v1.BrakeForce * v102
                                    child["#AV"].angularvelocity = Vector3.new()
                                end
                            else
                                v102 = n4

                                local v1113 = v5

                                if v1113 == "Auto" then
                                    v1113 = n8

                                    if v1113 == -1 then
                                        v102 = n3
                                    end
                                end

                                v1113 = child["#AV"]

                                local v1115 = math.abs(lookVector.x)

                                v85 = lookVector.y

                                local v1114 = math.abs(v85)

                                v101 = lookVector.z
                                v85 = math.abs(v101)
                                v1113.maxTorque = Vector3.new(v1115, v1114, v85) * v1.BrakeForce * v102
                                child["#AV"].angularvelocity = Vector3.new()
                            end
                        end
                    else
                        v102 = n4

                        local v1116 = v5

                        if v1116 == "Auto" then
                            v1116 = n8

                            if v1116 == -1 then
                                v102 = n3
                            end
                        end

                        v1116 = child["#AV"]

                        local v1118 = math.abs(lookVector.x)

                        v85 = lookVector.y

                        local v1117 = math.abs(v85)

                        v101 = lookVector.z
                        v85 = math.abs(v101)
                        v1116.maxTorque = Vector3.new(v1118, v1117, v85) * v1.BrakeForce * v102
                        child["#AV"].angularvelocity = Vector3.new()
                    end
                end
            else
                v1081 = v5

                if v1081 == "Auto" then
                    v1081 = n8

                    if v1081 > -1 then
                        v1081 = n4

                        if v1081 == 0 then
                            v1081 = false

                            for _, v1119 in pairs(t1) do
                                if v1119 == child then
                                    v1081 = true
                                end
                            end

                            if v1081 then
                                local v1120 = if script.Parent.IsOn.Value then 1 else 0

                                v104 = n3
                                v86 = v5

                                if v86 == "Auto" then
                                    v86 = n8

                                    if v86 == -1 then
                                        v104 = n4
                                    end
                                end

                                v106 = v10

                                if v106 then
                                    v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                    v103 = math.abs(v105) - v1.TCSThreshold
                                    v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                else
                                    v86 = 1
                                end

                                v11 = v86 < 1
                                v106 = if n8 == -1 then -1 else 1

                                local v1122 = child["#AV"]

                                new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                local v1124 = n7

                                v1122.maxTorque = new * v1124 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1120
                                child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                            else
                                child["#AV"].maxTorque = Vector3.new()
                                child["#AV"].angularvelocity = Vector3.new()
                            end
                        else
                            v1081 = n8

                            if v1081 == -1 then
                                local v1125 = n3

                                v1081 = v1125 - v1.IdleThrottle

                                if v1081 == 0 then
                                    v1081 = false

                                    for _, v1126 in pairs(t1) do
                                        if v1126 == child then
                                            v1081 = true
                                        end
                                    end

                                    if v1081 then
                                        v1125 = if script.Parent.IsOn.Value then 1 else 0
                                        v104 = n3
                                        v86 = v5

                                        if v86 == "Auto" then
                                            v86 = n8

                                            if v86 == -1 then
                                                v104 = n4
                                            end
                                        end

                                        v106 = v10

                                        if v106 then
                                            v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                            v103 = math.abs(v105) - v1.TCSThreshold
                                            v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                        else
                                            v86 = 1
                                        end

                                        v11 = v86 < 1
                                        v106 = if n8 == -1 then -1 else 1

                                        local v1128 = child["#AV"]

                                        new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                        local v1130 = n7

                                        v1128.maxTorque = new * v1130 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1125
                                        child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                    else
                                        child["#AV"].maxTorque = Vector3.new()
                                        child["#AV"].angularvelocity = Vector3.new()
                                    end
                                else
                                    v102 = n4
                                    v1125 = v5

                                    if v1125 == "Auto" then
                                        v1125 = n8

                                        if v1125 == -1 then
                                            v102 = n3
                                        end
                                    end

                                    v1125 = child["#AV"]

                                    local v1132 = math.abs(lookVector.x)

                                    v85 = lookVector.y

                                    local v1131 = math.abs(v85)

                                    v101 = lookVector.z
                                    v85 = math.abs(v101)
                                    v1125.maxTorque = Vector3.new(v1132, v1131, v85) * v1.BrakeForce * v102
                                    child["#AV"].angularvelocity = Vector3.new()
                                end
                            else
                                v102 = n4

                                local v1133 = v5

                                if v1133 == "Auto" then
                                    v1133 = n8

                                    if v1133 == -1 then
                                        v102 = n3
                                    end
                                end

                                v1133 = child["#AV"]

                                local v1135 = math.abs(lookVector.x)

                                v85 = lookVector.y

                                local v1134 = math.abs(v85)

                                v101 = lookVector.z
                                v85 = math.abs(v101)
                                v1133.maxTorque = Vector3.new(v1135, v1134, v85) * v1.BrakeForce * v102
                                child["#AV"].angularvelocity = Vector3.new()
                            end
                        end
                    else
                        v1081 = n8

                        if v1081 == -1 then
                            local v1136 = n3

                            v1081 = v1136 - v1.IdleThrottle

                            if v1081 == 0 then
                                v1081 = false

                                for _, v1137 in pairs(t1) do
                                    if v1137 == child then
                                        v1081 = true
                                    end
                                end

                                if v1081 then
                                    v1136 = if script.Parent.IsOn.Value then 1 else 0
                                    v104 = n3
                                    v86 = v5

                                    if v86 == "Auto" then
                                        v86 = n8

                                        if v86 == -1 then
                                            v104 = n4
                                        end
                                    end

                                    v106 = v10

                                    if v106 then
                                        v105 = child.RotVelocity.Magnitude * (child.Size.x / 2) - child.Velocity.Magnitude
                                        v103 = math.abs(v105) - v1.TCSThreshold
                                        v86 = 1 - math.min(math.max(0, v103) / v1.TCSGradient, 1) * (1 - v1.TCSLimit)
                                    else
                                        v86 = 1
                                    end

                                    v11 = v86 < 1
                                    v106 = if n8 == -1 then -1 else 1

                                    local v1139 = child["#AV"]

                                    new = Vector3.new(math.abs(lookVector.x), math.abs(lookVector.y), (math.abs(lookVector.z)))

                                    local v1141 = n7

                                    v1139.maxTorque = new * v1141 * (1 + (child.RotVelocity.Magnitude / 60) ^ 1.15) * v104 * v86 * v102 * v1136
                                    child["#AV"].angularvelocity = lookVector * v100 * v80 * v106
                                else
                                    child["#AV"].maxTorque = Vector3.new()
                                    child["#AV"].angularvelocity = Vector3.new()
                                end
                            else
                                v102 = n4
                                v1136 = v5

                                if v1136 == "Auto" then
                                    v1136 = n8

                                    if v1136 == -1 then
                                        v102 = n3
                                    end
                                end

                                v1136 = child["#AV"]

                                local v1143 = math.abs(lookVector.x)

                                v85 = lookVector.y

                                local v1142 = math.abs(v85)

                                v101 = lookVector.z
                                v85 = math.abs(v101)
                                v1136.maxTorque = Vector3.new(v1143, v1142, v85) * v1.BrakeForce * v102
                                child["#AV"].angularvelocity = Vector3.new()
                            end
                        else
                            v102 = n4

                            local v1144 = v5

                            if v1144 == "Auto" then
                                v1144 = n8

                                if v1144 == -1 then
                                    v102 = n3
                                end
                            end

                            v1144 = child["#AV"]

                            local v1146 = math.abs(lookVector.x)

                            v85 = lookVector.y

                            local v1145 = math.abs(v85)

                            v101 = lookVector.z
                            v85 = math.abs(v101)
                            v1144.maxTorque = Vector3.new(v1146, v1145, v85) * v1.BrakeForce * v102
                            child["#AV"].angularvelocity = Vector3.new()
                        end
                    end
                else
                    v102 = n4

                    local v1147 = v5

                    if v1147 == "Auto" then
                        v1147 = n8

                        if v1147 == -1 then
                            v102 = n3
                        end
                    end

                    v1147 = child["#AV"]

                    local v1149 = math.abs(lookVector.x)

                    v85 = lookVector.y

                    local v1148 = math.abs(v85)

                    v101 = lookVector.z
                    v85 = math.abs(v101)
                    v1147.maxTorque = Vector3.new(v1149, v1148, v85) * v1.BrakeForce * v102
                    child["#AV"].angularvelocity = Vector3.new()
                end
            end
        end
    end
end

function Flip() -- line: 436
    -- upvalues: Value (copy), v12 (ref), v13 (ref)
    if (Value.DriveSeat.CFrame * CFrame.Angles(1.5707963267948966, 0, 0)).lookVector.y > 0.1 or v13 then
        v12 = tick()
    elseif tick() - v12 >= 3 then
        v13 = true

        local Flip = Value.DriveSeat.Flip

        Flip.maxTorque = Vector3.new(10000, 0, 10000)
        Flip.P = 3000
        Flip.D = 500
        wait(1)
        Flip.maxTorque = Vector3.new(0, 0, 0)
        Flip.P = 0
        Flip.D = 0
        v13 = false
    end
end

local README = require(Value["A-Chassis Tune"].README)

print("//INSPARE: AC6 Loaded - Build " .. README)

local n13 = 0

while wait() do
    Steering()
    Engine()

    if v1.AutoFlip then
        Flip()
    end

    v2 = script.Parent.IsOn.Value
    v14 = script.Parent.ControlsOpen.Value
    script.Parent.Values.Gear.Value = n8
    script.Parent.Values.RPM.Value = n5
    script.Parent.Values.Horsepower.Value = n6
    script.Parent.Values.Torque.Value = n6 * 5250 / n5
    script.Parent.Values.TransmissionMode.Value = v5
    script.Parent.Values.Throttle.Value = n3
    script.Parent.Values.Brake.Value = n4

    local SteerC = script.Parent.Values.SteerC
    local v1152 = 1 - math.min(Value.DriveSeat.Velocity.Magnitude / v1.SteerDecay, 1 - v1.MinSteer)

    SteerC.Value = n2 * v1152
    script.Parent.Values.SteerT.Value = n1
    script.Parent.Values.PBrake.Value = v9
    script.Parent.Values.TCS.Value = v10
    script.Parent.Values.TCSActive.Value = v11
    script.Parent.Values.Velocity.Value = Value.DriveSeat.Velocity

    if n13 ~= n8 then
        n13 = n8
        Value.DriveSeat.MaxSpeed = Value.DriveSeat.Velocity.Magnitude * (v1.Redline / n5)
    end
end
