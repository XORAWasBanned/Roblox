-- Path: ReplicatedStorage.HDAdminHDClient.Modules.FlyCommand
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain
local t1 = {}

local function setCollisionGroupRecursive(p1, p2) -- line: 6
    -- upvalues: HDAdminMain (copy)
    for _, descendant in pairs(p1:GetDescendants()) do
        if descendant:IsA("BasePart") then
            HDAdminMain.physicsService:SetPartCollisionGroup(descendant, p2)
        end
    end
end

function t1.Fly(_, p4, p5) -- line: 15
    -- upvalues: HDAdminMain (copy), setCollisionGroupRecursive (copy)
    local v1 = if p4 == "fly2" then "Sit" else "PlatformStand"
    local HRP = HDAdminMain:GetModule("cf"):GetHRP()
    local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid()

    if HRP and Humanoid then
        local BodyPosition = Instance.new("BodyPosition")

        BodyPosition.MaxForce = Vector3.new(1e999, 1e999, 1e999)
        BodyPosition.Position = HRP.Position + Vector3.new(0, 4, 0)
        BodyPosition.Name = "HDAdminFlyForce"
        BodyPosition.Parent = HRP

        local BodyGyro = Instance.new("BodyGyro")

        BodyGyro.D = 50
        BodyGyro.MaxTorque = Vector3.new(1e999, 1e999, 1e999)

        if p5 then
            BodyGyro.P = 2000
        else
            BodyGyro.P = 200
        end

        BodyGyro.Name = "HDAdminFlyGyro"
        BodyGyro.CFrame = HRP.CFrame
        BodyGyro.Parent = HRP

        if p5 then
            setCollisionGroupRecursive(workspace, "Group1")
            setCollisionGroupRecursive(HDAdminMain.player.Character, "Group2")
        end

        local v2 = 0
        local v3 = 0
        local v4 = tick()
        local Position = HRP.Position

        repeat
            local v5 = tick() - v4
            local unit = (HDAdminMain.camera.Focus.p - HDAdminMain.camera.CFrame.p).unit
            local v6 = HDAdminMain.commandSpeeds[p4]
            local NextMovement, NextMovement2 = HDAdminMain:GetModule("cf"):GetNextMovement(v5, v6 * 10)
            local HRPPosition = HRP.Position
            local v7 = CFrame.new(HRPPosition, HRPPosition + unit) * NextMovement
            local v8 = 750 + v6 * 0.2

            if p5 then
                v8 /= 2
            end

            if NextMovement.p == Vector3.new() then
                v3 += 1

                if (HRP.Position - Position).magnitude > 6 and v3 >= 4 then
                    BodyPosition.Position = HRP.Position
                end

                v2 = 1
            else
                BodyPosition.D = v8
                v2 += 1
                v3 = 0
                BodyPosition.Position = v7.p
            end

            if math.abs(v2) > 25 then
                v2 = 25
            end

            if BodyPosition.D == v8 then
                local _ = v2 * NextMovement2.X * -0.5
                local v9 = if p5 then 0 else v2 * NextMovement2.Z

                BodyGyro.CFrame = v7 * CFrame.Angles(math.rad(v9), 0, 0)
            end

            v4 = tick()
            Position = HRP.Position
            Humanoid[v1] = true
            wait()
        until not HDAdminMain.commandsActive[p4] or not Humanoid or not HRP

        BodyPosition:Destroy()
        BodyGyro:Destroy()

        if Humanoid then
            Humanoid[v1] = false
        end

        if p5 then
            setCollisionGroupRecursive(workspace, "Group3")
        end
    end

    HDAdminMain.commandsActive[p4] = nil
end

return t1
