-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.b6
-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local u5 = require(script.Parent.Parent.Shared.u5)
local t1 = {}
local MOVER = u5.CODES.MOVER
local t2 = {
    "WalkSpeed",
    "JumpPower",
    "JumpHeight",
    "HipHeight"
}
local t3 = {
    Enum.HumanoidStateType.Running,
    Enum.HumanoidStateType.Freefall,
    Enum.HumanoidStateType.Landed,
    Enum.HumanoidStateType.Jumping
}
local t4 = {
    [Enum.HumanoidStateType.Running] = true,
    [Enum.HumanoidStateType.RunningNoPhysics] = true
}
local t5 = {
    [Enum.HumanoidStateType.Climbing] = true,
    [Enum.HumanoidStateType.Swimming] = true,
    [Enum.HumanoidStateType.Seated] = true,
    [Enum.HumanoidStateType.Physics] = true,
    [Enum.HumanoidStateType.Ragdoll] = true,
    [Enum.HumanoidStateType.FallingDown] = true,
    [Enum.HumanoidStateType.GettingUp] = true,
    [Enum.HumanoidStateType.Dead] = true
}
local t6 = {
    BodyVelocity = true,
    BodyGyro = true,
    BodyPosition = true,
    BodyAngularVelocity = true,
    BodyThrust = true,
    LinearVelocity = true,
    AngularVelocity = true,
    AlignPosition = true,
    AlignOrientation = true,
    VectorForce = true
}

local function bucket(p1) -- line: 42
    return (math.floor(os.clock() / p1))
end

local function fmt(p2) -- line: 46
    if type(p2) == "boolean" then
        if p2 then
            return "1"
        end

        return "0"
    end

    if type(p2) == "number" and p2 == p2 and math.abs(p2) ~= 1e999 then
        return ("%.2f"):format(p2)
    end

    return "0.00"
end

local function isValidVec3(p3) -- line: 56
    if typeof(p3) ~= "Vector3" or p3.X ~= p3.X or p3.Y ~= p3.Y or p3.Z ~= p3.Z then
        return false
    end

    if math.abs(p3.X) < 1E+07 then
        if not (math.abs(p3.Y) < 1E+07) then
            return false
        end

        return math.abs(p3.Z) < 1E+07
    end

    return false
end

local function hasMover(p4) -- line: 61
    -- upvalues: t6 (copy)
    for _, descendant in ipairs(p4:GetDescendants()) do
        if t6[descendant.ClassName] then
            return true
        end
    end

    return false
end

local function isClientInWater(p5, p6) -- line: 70
    -- upvalues: Workspace (copy), isValidVec3 (copy)
    local Position = p6.Position

    if not isValidVec3(Position) then
        return false
    end

    local v2 = Position - Vector3.new(4, 6, 4)
    local v3 = Position + Vector3.new(4, 4, 4)
    local v4 = Region3.new(v2, v3):ExpandToGrid(4)

    local function v5() -- line: 78
        -- upvalues: v4 (copy), Workspace (copy)
        return Workspace.Terrain:ReadVoxels(v4, 4)
    end

    local ok, result = pcall(v5)

    if ok and result then
        local Size = result.Size

        for i = 1, Size.X do
            for j = 1, Size.Y do
                for k = 1, Size.Z do
                    if result[i][j][k] == Enum.Material.Water then
                        return true
                    end
                end
            end
        end
    end

    local function v6() -- line: 93
        -- upvalues: p5 (copy), p6 (copy), Workspace (copy)
        local v7 = OverlapParams.new()

        v7.FilterType = Enum.RaycastFilterType.Exclude
        v7.FilterDescendantsInstances = { p5 }

        local PartBoundsInBox = Workspace:GetPartBoundsInBox(p6.CFrame, p6.Size + Vector3.new(4, 6, 4), v7)

        for _, v8 in ipairs(PartBoundsInBox) do
            if v8.Material == Enum.Material.Water or string.find(string.lower(v8.Name), "water", 1, true) then
                return true
            end
        end

        return false
    end

    local ok2, result2 = pcall(v6)

    if not ok2 or not result2 then
        result2 = false
    end

    return result2
end

local function watchCharacter(p7, p8, p9) -- line: 108
    -- upvalues: Players (copy), RunService (copy), Workspace (copy), MOVER (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), isValidVec3 (copy), isClientInWater (copy)
    local v9 = p9:WaitForChild("Humanoid", 10)
    local v10 = p9:WaitForChild("HumanoidRootPart", 10)

    if not v9 or not v10 then
        return
    end

    local t7 = {}

    local function on(p10, p11) -- line: 115
        -- upvalues: t7 (copy)
        t7[#t7 + 1] = p10:Connect(p11)
    end

    local function prop(p12, p13) -- line: 118
        -- upvalues: p7 (copy), MOVER (copy)
        p7(MOVER, 3, p12 .. "\n" .. (if type(p13) == "boolean" then if p13 then "1" else "0" elseif type(p13) == "number" and p13 == p13 and math.abs(p13) ~= 1e999 then ("%.2f"):format(p13) else "0.00"), ("PR:%s:%s:%d"):format(p12, if type(p13) == "boolean" then if p13 then "1" else "0" elseif type(p13) == "number" and p13 == p13 and math.abs(p13) ~= 1e999 then ("%.2f"):format(p13) else "0.00", (math.floor(os.clock() / 5))))
    end

    if p8.CheckProperties ~= false then
        for _, v14 in ipairs(t2) do
            local PropertyChangedSignal = v9:GetPropertyChangedSignal(v14)

            local function v15() -- line: 124
                -- upvalues: p7 (copy), v9 (copy), v14 (copy), MOVER (copy)
                local v16 = v9[v14]

                p7(MOVER, 3, v14 .. "\n" .. (if type(v16) == "boolean" then if v16 then "1" else "0" elseif type(v16) == "number" and v16 == v16 and math.abs(v16) ~= 1e999 then ("%.2f"):format(v16) else "0.00"), ("PR:%s:%s:%d"):format(v14, if type(v16) == "boolean" then if v16 then "1" else "0" elseif type(v16) == "number" and v16 == v16 and math.abs(v16) ~= 1e999 then ("%.2f"):format(v16) else "0.00", (math.floor(os.clock() / 5))))
            end

            t7[#t7 + 1] = PropertyChangedSignal:Connect(v15)
        end

        local PlatformStand = v9:GetPropertyChangedSignal("PlatformStand")

        local function v20() -- line: 128
            -- upvalues: p7 (copy), v9 (copy), MOVER (copy)
            if v9.PlatformStand then
                p7(MOVER, 3, "PlatformStand" .. "\n" .. "1", ("PR:%s:%s:%d"):format("PlatformStand", "1", (math.floor(os.clock() / 5))))
            end
        end

        t7[#t7 + 1] = PlatformStand:Connect(v20)

        local Anchored = v10:GetPropertyChangedSignal("Anchored")

        local function v23() -- line: 133
            -- upvalues: p7 (copy), v10 (copy), MOVER (copy)
            if v10.Anchored then
                p7(MOVER, 3, "Anchored" .. "\n" .. "1", ("PR:%s:%s:%d"):format("Anchored", "1", (math.floor(os.clock() / 5))))
            end
        end

        t7[#t7 + 1] = Anchored:Connect(v23)

        local function watchCollide(p14) -- line: 138
            -- upvalues: p7 (copy), v9 (copy), t7 (copy), MOVER (copy)
            if p14:IsA("BasePart") and p14.CanCollide then
                local CanCollide = p14:GetPropertyChangedSignal("CanCollide")

                local function v26() -- line: 142
                    -- upvalues: p14 (copy), p7 (copy), v9 (copy), MOVER (copy)
                    if not p14.CanCollide and v9.Health > 0 then
                        p7(MOVER, 3, "CanCollide\n0\n" .. p14.Name, ("PR:CanCollide:%s:%d"):format(p14.Name, (math.floor(os.clock() / 5))))
                    end
                end

                t7[#t7 + 1] = CanCollide:Connect(v26)
            end
        end

        for _, child in ipairs(p9:GetChildren()) do
            watchCollide(child)
        end

        local Animate = p9:FindFirstChild("Animate")

        if Animate and Animate:IsA("BaseScript") then
            local Enabled = Animate:GetPropertyChangedSignal("Enabled")

            local function v29() -- line: 154
                -- upvalues: p7 (copy), Animate (copy), MOVER (copy)
                if Animate.Enabled then
                    return
                end

                p7(MOVER, 3, "Animate" .. "\n" .. "0", ("PR:%s:%s:%d"):format("Animate", "0", (math.floor(os.clock() / 5))))
            end

            t7[#t7 + 1] = Enabled:Connect(v29)

            local AncestryChanged = Animate.AncestryChanged

            local function v32(_, p16) -- line: 159
                -- upvalues: p7 (copy), p9 (copy), v9 (copy), MOVER (copy)
                if p16 == nil and p9.Parent and v9.Health > 0 then
                    p7(MOVER, 3, "Animate\n-1", "PR:Animate:removed:" .. math.floor(os.clock() / 5))
                end
            end

            t7[#t7 + 1] = AncestryChanged:Connect(v32)
        end
    end

    if p8.CheckStates ~= false then
        local StateEnabledChanged = v9.StateEnabledChanged

        local function v34() -- line: 168
            -- upvalues: p7 (copy), v9 (copy), MOVER (copy), t3 (copy)
            for _, v35 in ipairs(t3) do
                if v9:GetStateEnabled(v35) then
                    return
                end
            end

            p7(MOVER, 2, "Running/Freefall/Landed/Jumping disabled", "MV:STATES:" .. math.floor(os.clock() / 5))
        end

        t7[#t7 + 1] = StateEnabledChanged:Connect(v34)
    end

    local elapsed = os.clock()
    local Position
    local Y = nil
    local n1 = 0
    local n2 = 0
    local n3 = 0
    local n4 = 0
    local v37 = RaycastParams.new()

    v37.FilterType = Enum.RaycastFilterType.Exclude
    v37.FilterDescendantsInstances = { p9 }
    v37.IgnoreWater = true

    local function floorBelow() -- line: 187
        -- upvalues: p8 (copy), v9 (copy), v10 (copy), v37 (copy), Workspace (copy)
        local v38 = v9.HipHeight + v10.Size.Y * 0.5 + (p8.GroundMargin or 3)
        local v39 = Vector3.new(v10.Size.X, 0.2, v10.Size.Z)
        local Blockcast = Workspace.Blockcast
        local CFrame = v10.CFrame
        local v41 = Vector3.new(0, -v38, 0)
        local ok, result = pcall(Blockcast, Workspace, CFrame, v39, v41, v37)

        if not ok or not result then
            result = nil
        end

        return result
    end

    local v42
    local n5 = 0
    local n6 = 0
    local n7 = 0

    if p8.CheckInfiniteJump ~= false then
        local StateChanged = v9.StateChanged

        local function v43(p17, p18) -- line: 200
            -- upvalues: p7 (copy), p8 (copy), p9 (copy), v9 (copy), v10 (copy), elapsed (copy), floorBelow (copy), v42 (ref), n5 (ref), MOVER (copy), t4 (copy), t6 (copy)
            if p18 ~= Enum.HumanoidStateType.Jumping or p17 ~= Enum.HumanoidStateType.Freefall then
                if t4[p18] or p18 == Enum.HumanoidStateType.Landed or p18 == Enum.HumanoidStateType.Climbing or p18 == Enum.HumanoidStateType.Swimming or p18 == Enum.HumanoidStateType.Seated then
                    n5 = 0
                    v42 = nil
                end
            else
                local elapsed2 = os.clock()

                if elapsed2 - elapsed >= (p8.SpawnGrace or 3) and not v9.SeatPart and not v9.Sit and not v9.PlatformStand and not v10.Anchored then
                    local v44 = false
                    local v45

                    for _, descendant in ipairs(p9:GetDescendants()) do
                        if t6[descendant.ClassName] then
                            v45 = true
                            v44 = true
                            break
                        end
                    end

                    if not v44 then
                        v45 = false
                    end

                    if not v45 and v9.FloorMaterial == Enum.Material.Air and not floorBelow() and v42 and elapsed2 - v42 > 0.25 then
                        n5 += 1

                        if n5 >= (p8.InfiniteJumpStrikes or 2) then
                            p7(MOVER, 7, ("InfiniteJump\n%d"):format(n5), "IJ:" .. math.floor(os.clock() / 3))
                            n5 = 0
                        end
                    end
                end
            end
        end

        t7[#t7 + 1] = StateChanged:Connect(v43)
    end

    local Heartbeat = RunService.Heartbeat

    local function v49(p19) -- line: 222
        -- upvalues: p7 (copy), p8 (copy), p9 (copy), v9 (copy), v10 (copy), elapsed (copy), Position (ref), Y (ref), n1 (ref), n2 (ref), n3 (ref), n4 (ref), floorBelow (copy), v42 (ref), n5 (ref), n6 (ref), n7 (ref), Players (copy), Workspace (copy), MOVER (copy), t4 (copy), t5 (copy), t6 (copy), isValidVec3 (copy), isClientInWater (copy)
        if not v10.Parent or v9.Health <= 0 or p19 <= 0 or p19 > 0.5 then
            Position = nil
            Y = nil

            return
        end

        local Position2, AssemblyLinearVelocity = v10.Position, v10.AssemblyLinearVelocity

        if not (isValidVec3(Position2) and isValidVec3(AssemblyLinearVelocity)) then
            Position = nil
            Y = nil
        else
            local State = v9:GetState()
            local v50

            if os.clock() - elapsed < (p8.SpawnGrace or 3) then
                v50 = true
            elseif v9.SeatPart ~= nil then
                v50 = true
            else
                local Sit = v9.Sit

                if Sit then
                    v50 = Sit
                else
                    local PlatformStand = v9.PlatformStand

                    if PlatformStand then
                        v50 = PlatformStand
                    else
                        local Anchored = v10.Anchored

                        if Anchored then
                            v50 = Anchored
                        else
                            local v51 = false

                            for _, descendant in ipairs(p9:GetDescendants()) do
                                if t6[descendant.ClassName] then
                                    v50 = true
                                    v51 = true
                                    break
                                end
                            end

                            if not v51 then
                                v50 = false
                            end
                        end
                    end
                end
            end

            if not v50 and v9.FloorMaterial == Enum.Material.Air and not t5[State] and not floorBelow() then
                v42 = v42 or os.clock()
            else
                v42 = nil
                n5 = 0
            end

            if p8.CheckAirSwim ~= false and not v50 and State == Enum.HumanoidStateType.Swimming and v9.FloorMaterial == Enum.Material.Air and not floorBelow() and not isClientInWater(p9, v10) then
                n6 += p19

                if n6 >= (p8.AirSwimTime or 1.4) then
                    n6 = 0
                    p7(MOVER, 8, ("AirSwim\n%.1f"):format(Position2.Y), "AS:" .. math.floor(os.clock() / 3))
                end
            else
                local v56 = n6

                n6 = math.max(0, v56 - p19 * 2)
            end

            local AssemblyAngularVelocity = v10.AssemblyAngularVelocity

            if isValidVec3(AssemblyAngularVelocity) then
                if p8.CheckFling ~= false and not v50 and not t5[State] then
                    local Magnitude = AssemblyAngularVelocity.Magnitude

                    if (p8.FlingDampen or 100) < Magnitude then
                        v10.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                    end

                    if (p8.MaxAngularVelocity or 180) < Magnitude then
                        n7 += 1

                        if n7 >= (p8.FlingSteps or 6) then
                            n7 = 0
                            p7(MOVER, 9, ("Fling\n%.0f"):format(Magnitude), "FL:" .. math.floor(os.clock() / 3))
                        end
                    else
                        n7 = math.max(0, n7 - 1)
                    end
                else
                    n7 = 0
                end
            else
                v10.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            end

            if p8.CheckSpeed ~= false and Position and not v50 and t4[State] then
                local v61 = Position2 - Position
                local v62 = floorBelow()

                if v62 and v62.Instance then
                    v61 -= v62.Instance.AssemblyLinearVelocity * p19
                end

                local Magnitude = Vector3.new(v61.X, 0, v61.Z).Magnitude

                if (p8.TeleportIgnore or 15) < Magnitude then
                    n1 = 0
                    n2 = 0
                    n3 = 0
                else
                    n1 += Magnitude
                    n2 += p19

                    if n2 >= (p8.SpeedWindow or 0.25) then
                        local v64 = n1 / n2

                        if (tonumber(Players.LocalPlayer:GetAttribute("SdyMaxSpeed")) or 16) * (p8.SpeedTolerance or 1.35) + (p8.SpeedSlack or 6) < v64 then
                            n3 += 1

                            if n3 >= (p8.SpeedWindows or 3) then
                                p7(MOVER, 4, ("%.1f\n%.2f"):format(v64, v9.WalkSpeed), "SP:" .. math.floor(os.clock() / 1))
                                n3 = 0
                            end
                        else
                            n3 = 0
                        end

                        n1 = 0
                        n2 = 0
                    end
                end
            else
                n1 = 0
                n2 = 0
                n3 = 0
            end

            local Gravity = Workspace.Gravity

            if p8.CheckAir ~= false and not v50 and not t5[State] and Gravity >= 50 and v9.FloorMaterial == Enum.Material.Air and not floorBelow() then
                local Y2 = AssemblyLinearVelocity.Y
                local v69 = Y

                v69 = v69 and Y > -(p8.FastFallGuard or 80) and p19 <= 0.25

                if v69 then
                    if Y2 - (Y - Gravity * p19) > (p8.AirTolerance or 0.5) * Gravity * p19 then
                        n4 += 1
                    else
                        n4 = math.max(0, n4 - 1)
                    end

                    if n4 >= (p8.AirSteps or 12) then
                        p7(MOVER, 5, ("%d\n%.1f"):format(n4, Y2), "AIR:" .. math.floor(os.clock() / 2))
                        n4 = 0
                    end
                end

                Y = Y2
            else
                Y = nil
                n4 = 0
            end

            Position = Position2
        end
    end

    t7[#t7 + 1] = Heartbeat:Connect(v49)
    p9.AncestryChanged:Connect(function(_, p21) -- line: 331
        -- upvalues: t7 (copy)
        if p21 ~= nil then
            return
        end

        for _, v74 in ipairs(t7) do
            v74:Disconnect()
        end
    end)
end

local t8 = {
    HumanoidRootPart = true,
    Head = true,
    UpperTorso = true,
    Torso = true,
    LowerTorso = true
}

local function watchOthers(p22, p23) -- line: 342
    -- upvalues: Players (copy), u5 (copy), t8 (copy)
    local LocalPlayer = Players.LocalPlayer
    local v75 = p23.Growth or 1.25

    local function watchPart(p24, p25) -- line: 345
        -- upvalues: p22 (copy), v75 (copy), u5 (copy), t8 (copy)
        if not (t8[p25.Name] and p25:IsA("BasePart")) then
            return
        end

        local v76 = p25.Size.Magnitude

        p25:GetPropertyChangedSignal("Size"):Connect(function() -- line: 350
            -- upvalues: p24 (copy), p25 (copy), v76 (ref), p22 (copy), v75 (copy), u5 (copy)
            local Magnitude = p25.Size.Magnitude

            if v76 * v75 < Magnitude then
                local Size = p25.Size

                p22(u5.CODES.HITBOX, 1, ("%d\n%s\n%.2f,%.2f,%.2f"):format(p24.UserId, p25.Name, Size.X, Size.Y, Size.Z), ("HB:%d:%s:%d"):format(p24.UserId, p25.Name, (math.floor(os.clock() / 5))))
            else
                v76 = math.max(v76, Magnitude)
            end
        end)
    end

    local function watchChar(p26, p27) -- line: 361
        -- upvalues: watchPart (copy)
        for _, child in ipairs(p27:GetChildren()) do
            watchPart(p26, child)
        end

        p27.ChildAdded:Connect(function(p28) -- line: 365
            -- upvalues: p26 (copy), watchPart (copy)
            watchPart(p26, p28)
        end)
    end

    local function watchPlayer(p29) -- line: 369
        -- upvalues: LocalPlayer (copy), watchChar (copy)
        if p29 == LocalPlayer then
            return
        end

        if p29.Character then
            watchChar(p29, p29.Character)
        end

        p29.CharacterAdded:Connect(function(p30) -- line: 376
            -- upvalues: p29 (copy), watchChar (copy)
            watchChar(p29, p30)
        end)
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if player.Character then
                watchChar(player, player.Character)
            end

            player.CharacterAdded:Connect(function(p31) -- line: 376
                -- upvalues: watchChar (copy), player (copy)
                watchChar(player, p31)
            end)
        end
    end

    Players.PlayerAdded:Connect(watchPlayer)
end

function t1.start(p32, p33, p34) -- line: 386
    -- upvalues: Players (copy), RunService (copy), Workspace (copy), ContextActionService (copy), UserInputService (copy), u5 (copy), MOVER (copy), watchCharacter (copy), watchOthers (copy)
    local HitboxExpander = p33.Detections.HitboxExpander

    if HitboxExpander and HitboxExpander.Enabled then
        watchOthers(p32, HitboxExpander)
    end

    local ClientMover = p33.Detections.ClientMover

    if ClientMover and ClientMover.Enabled then
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer then
            if ClientMover.CheckProperties ~= false then
                Workspace:GetPropertyChangedSignal("Gravity"):Connect(function() -- line: 400
                    -- upvalues: p32 (copy), Workspace (copy), MOVER (copy)
                    local Gravity = Workspace.Gravity
                    local v80 = "Gravity\n" .. (if type(Gravity) == "boolean" then if Gravity then "1" else "0" elseif type(Gravity) == "number" and Gravity == Gravity and math.abs(Gravity) ~= 1e999 then ("%.2f"):format(Gravity) else "0.00")
                    local Gravity2 = Workspace.Gravity

                    p32(MOVER, 3, v80, ("PR:Gravity:%s:%d"):format(if type(Gravity2) == "boolean" then if Gravity2 then "1" else "0" elseif type(Gravity2) == "number" and Gravity2 == Gravity2 and math.abs(Gravity2) ~= 1e999 then ("%.2f"):format(Gravity2) else "0.00", (math.floor(os.clock() / 5))))
                end)
            end

            local function freecamAllowed() -- line: 404
                -- upvalues: p34 (copy)
                if p34 and type(p34.freecamAllowed) == "function" then
                    local freecamAllowed = p34.freecamAllowed
                    local ok, result = pcall(freecamAllowed)
                    local v83 = ok and result == true

                    return v83
                end

                return false
            end

            local function v84() -- line: 412
                -- upvalues: p34 (copy), ContextActionService (copy), UserInputService (copy)
                ContextActionService:BindActionAtPriority("SdyBlockFreecamMacro", function(_, p36) -- line: 415
                    -- upvalues: p34 (copy), UserInputService (copy)
                    if p36 ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass
                    end

                    local v85 = false

                    if p34 then
                        if type(p34.freecamAllowed) == "function" then
                            local freecamAllowed = p34.freecamAllowed
                            local ok, result = pcall(freecamAllowed)

                            v85 = ok and result == true
                        end
                    end

                    if not v85 and (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)) then
                        return Enum.ContextActionResult.Sink
                    end

                    return Enum.ContextActionResult.Pass
                end, false, Enum.ContextActionPriority.High.Value + 100, Enum.KeyCode.P)
            end

            pcall(v84)

            local t9 = {
                {
                    Enum.KeyCode.W,
                    "f",
                    1
                },
                {
                    Enum.KeyCode.S,
                    "f",
                    -1
                },
                {
                    Enum.KeyCode.D,
                    "r",
                    1
                },
                {
                    Enum.KeyCode.A,
                    "r",
                    -1
                },
                {
                    Enum.KeyCode.E,
                    "u",
                    1
                },
                {
                    Enum.KeyCode.Q,
                    "u",
                    -1
                }
            }
            local n8 = 0
            local n9 = 0
            local t10 = {
                t = 0,
                match = 0,
                moved = 0,
                lastCam = nil,
                charStart = nil,
                hits = 0
            }

            local function resetFreecamWindow(p37) -- line: 437
                -- upvalues: t10 (copy)
                t10.t = 0
                t10.match = 0
                t10.moved = 0
                t10.lastCam = nil
                t10.charStart = p37
            end

            local function flagFreecam(p38, p39, p40, p41) -- line: 440
                -- upvalues: p32 (copy), n8 (ref), MOVER (copy)
                local elapsed = os.clock()

                if elapsed - n8 >= 3 then
                    n8 = elapsed
                    p32(MOVER, 6, ("Freecam\n%.0f"):format(p41), ("FC:%d"):format((math.floor(os.clock() / 3))))
                end

                local function v88() -- line: 446
                    -- upvalues: p38 (copy), p39 (copy), p40 (copy)
                    p38.CameraType = Enum.CameraType.Custom
                    p38.CameraSubject = p39
                    p38.CFrame = p40.CFrame * CFrame.new(0, 2, 10)
                end

                pcall(v88)
            end

            local function subjectPosition(p42, p43) -- line: 452
                local CameraSubject = p42.CameraSubject

                if CameraSubject and CameraSubject:IsA("Humanoid") and CameraSubject.RootPart then
                    return CameraSubject.RootPart.Position
                end

                if not (CameraSubject and CameraSubject:IsA("BasePart")) then
                    return p43.Position
                end

                return CameraSubject.Position
            end

            local n10 = 0
            local n11 = 0
            local v89
            local n12 = 0
            local n13 = 0
            local n14 = 0
            local v90
            local n15 = 0

            RunService.RenderStepped:Connect(function(p44) -- line: 464
                -- upvalues: p32 (copy), p33 (copy), p34 (copy), ClientMover (copy), LocalPlayer (copy), t9 (copy), n9 (ref), t10 (copy), flagFreecam (copy), n10 (ref), n11 (ref), v89 (ref), n12 (ref), n13 (ref), n14 (ref), v90 (ref), n15 (ref), Players (copy), RunService (copy), Workspace (copy), UserInputService (copy), u5 (copy)
                local v91 = if p34 then type(p34.freecamAllowed) == "function" else nil
                local v92

                if not p34 or not v91 then
                    v92 = false
                else
                    local freecamAllowed = p34.freecamAllowed
                    local ok, result = pcall(freecamAllowed)

                    v92 = ok and result == true
                end

                if not v92 then
                    local UnbindFromRenderStep = RunService.UnbindFromRenderStep

                    pcall(UnbindFromRenderStep, RunService, "Freecam")
                end

                local Character = LocalPlayer.Character
                local v93 = Character

                if Character then
                    v93 = Character:FindFirstChild("HumanoidRootPart")
                    Character = Character:FindFirstChildOfClass("Humanoid")
                end

                local CurrentCamera = Workspace.CurrentCamera

                if not v92 and v93 and Character and Character.Health > 0 and CurrentCamera and not Character.SeatPart then
                    local v94 = (LocalPlayer.CameraMaxZoomDistance or 128) + Character.CameraOffset.Magnitude + (ClientMover.FreecamExtraDistance or 15)
                    local CFramePosition = CurrentCamera.CFrame.Position
                    local CameraSubject = CurrentCamera.CameraSubject
                    local Position

                    if CameraSubject and CameraSubject:IsA("Humanoid") and CameraSubject.RootPart then
                        Position = CameraSubject.RootPart.Position
                    else
                        local BasePart = if CameraSubject then CameraSubject:IsA("BasePart") else nil

                        Position = if not CameraSubject or not BasePart then v93.Position else CameraSubject.Position
                    end

                    local Magnitude = (CFramePosition - Position).Magnitude

                    if CurrentCamera.CameraType ~= Enum.CameraType.Custom or not (v94 < Magnitude) then
                        n9 = 0
                    else
                        n9 += 1

                        if n9 >= 3 then
                            n9 = 0
                            flagFreecam(CurrentCamera, Character, v93, Magnitude)
                        end
                    end

                    if not t10.charStart then
                        local Position = v93.Position

                        t10.t = 0
                        t10.match = 0
                        t10.moved = 0
                        t10.lastCam = nil
                        t10.charStart = Position
                    end

                    if t10.lastCam and p44 > 0 and p44 < 0.5 then
                        local v95 = CFramePosition - t10.lastCam
                        local Magnitude = v95.Magnitude

                        t10.moved += Magnitude

                        if Magnitude > 0.01 then
                            local CFrame = CurrentCamera.CFrame
                            local v96 = Vector3.new(0, 0, 0)

                            for _, v97 in ipairs(t9) do
                                if UserInputService:IsKeyDown(v97[1]) then
                                    v96 += (v97[2] == "f" and CFrame.LookVector or v97[2] == "r" and CFrame.RightVector or Vector3.new(0, 1, 0)) * v97[3]
                                end
                            end

                            if v96.Magnitude > 0.01 and v95.Unit:Dot(v96.Unit) > 0.7 then
                                t10.match += Magnitude
                            end
                        end

                        t10.t += p44
                    end

                    t10.lastCam = CFramePosition

                    if t10.t >= 1 then
                        local Magnitude2 = (v93.Position - t10.charStart).Magnitude

                        if v94 < Magnitude and Magnitude2 < 2 and t10.match >= (ClientMover.FreecamMinMove or 6) and t10.match >= t10.moved * 0.6 then
                            t10.hits += 1

                            if t10.hits >= (ClientMover.FreecamWindows or 3) then
                                t10.hits = 0
                                flagFreecam(CurrentCamera, Character, v93, Magnitude)
                            end
                        else
                            t10.hits = 0
                        end

                        local Position = v93.Position

                        t10.t = 0
                        t10.match = 0
                        t10.moved = 0
                        t10.lastCam = nil
                        t10.charStart = Position
                    end
                else
                    n9 = 0
                    t10.hits = 0
                    t10.charStart = nil
                end

                local Aimbot = p33.Detections.Aimbot

                if not (Aimbot and Aimbot.Enabled and v93 and Character and Character.Health > 0 and CurrentCamera and p44 and p44 > 0 and p44 < 0.1) then
                    return
                end

                local CFramePosition, LookVector = CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector
                local n16 = 1e999
                local n17 = 0
                local v98

                for _, player in ipairs(Players:GetPlayers()) do
                    local v99 = player ~= LocalPlayer and player.Character or nil
                    local v100, v101

                    if v99 then
                        v100 = v99:FindFirstChildOfClass("Humanoid")
                        v101 = v99:FindFirstChild("HumanoidRootPart")
                    else
                        v101 = v99
                        v100 = v99
                    end

                    if v100 and v100.Health > 0 and v101 then
                        local v102 = v101.AssemblyLinearVelocity - v93.AssemblyLinearVelocity
                        local t11 = {
                            v101
                        }
                        local Head = v99:FindFirstChild("Head")

                        if Head and Head:IsA("BasePart") then
                            t11[2] = Head
                        end

                        for _, v106 in ipairs(t11) do
                            local v107 = v106.Position - CFramePosition
                            local Magnitude = v107.Magnitude

                            if Magnitude > 6 and Magnitude < 350 then
                                local v108 = v107 / Magnitude
                                local Magnitude2 = (v102 - v108 * v102:Dot(v108)).Magnitude
                                local v111 = math.acos((math.clamp(LookVector:Dot(v108), -1, 1)))

                                if v111 < n16 then
                                    n17 = Magnitude2
                                    v98 = player
                                    n16 = v111
                                end
                            end
                        end
                    end
                end

                local elapsed = os.clock()
                local v112 = if v98 and n16 < (Aimbot.LockAngle or 0.00012) and (Aimbot.MinTangential or 5) < n17 then v98 else nil
                local v113, v114

                if v112 then
                    if v112 == v89 then
                        v114 = true
                    else
                        v89 = v112
                        v113 = 1
                        v114 = false
                    end
                else
                    v89 = v112
                    v113 = 0
                    v114 = false
                end

                if v114 then
                    n10 += 1

                    if n10 >= (Aimbot.LockFrames or 50) then
                        n10 = 0

                        if elapsed - n12 > 20 then
                            n11 = 0
                        end

                        n12 = elapsed
                        n11 += 1

                        if n11 >= (Aimbot.Strikes or 3) then
                            n11 = 0
                            p32(u5.CODES.AIMBOT, 1, v112.Name, ("AIM:%d:%d"):format(v112.UserId, (math.floor(os.clock() / 5))))
                        end
                    end
                else
                    n10 = v113
                end

                local v118 = if v98 and n16 < (Aimbot.SoftAngle or 0.002) and (Aimbot.SoftMinTangential or 8) < n17 then v98 else nil

                if not v118 or v118 ~= v90 then
                    v90 = v118
                    n13 = 0
                else
                    n13 += p44

                    if n13 >= (Aimbot.SoftTime or 1.5) then
                        n13 = 0

                        if elapsed - n15 > (Aimbot.SoftWindow or 30) then
                            n14 = 0
                        end

                        n15 = elapsed
                        n14 += 1

                        if n14 >= (Aimbot.SoftStrikes or 4) then
                            n14 = 0
                            p32(u5.CODES.AIMBOT, 2, v118.Name, ("AIMS:%d:%d"):format(v118.UserId, (math.floor(os.clock() / 5))))
                        end
                    end
                end
            end)

            if LocalPlayer.Character then
                task.spawn(watchCharacter, p32, ClientMover, LocalPlayer.Character)
            end

            LocalPlayer.CharacterAdded:Connect(function(p45) -- line: 611
                -- upvalues: p32 (copy), ClientMover (copy), watchCharacter (copy)
                watchCharacter(p32, ClientMover, p45)
            end)
        end
    end
end

return table.freeze(t1)
