-- Path: ReplicatedStorage.HDAdminHDClient.Modules.ClientCommands
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain
local _ = HDAdminMain.settings
local t1 = {}
local t2 = {}
local t3 = {}
local v1 = TweenInfo.new(0.7)
local t4 = {
    ping = {
        Function = function(_, _) -- Function | line: 21
            -- upvalues: HDAdminMain (copy)
            local v2 = tick()

            HDAdminMain.signals.GetPing:InvokeServer(math.random(1, 1000))

            local v4 = math.floor((tick() - v2) / 2 * 1000 * 1000 + 0.5) / 1000

            HDAdminMain:GetModule("Notices"):Notice("Notice", HDAdminMain.hdAdminCoreName, "Your ping is " .. v4 .. "!")
        end
    },
    blur = {
        Function = function(_, p4) -- Function | line: 38
            -- upvalues: HDAdminMain (copy)
            HDAdminMain.blur.Size = p4[2] ~= 0 and p4[2] or 20
        end,
        UnFunction = function(_, _) -- UnFunction | line: 41
            -- upvalues: HDAdminMain (copy)
            HDAdminMain.blur.Size = 0
        end
    },
    showGuis = {
        Function = function(_, _) -- Function | line: 51
            -- upvalues: t1 (ref)
            for v5, _ in pairs(t1) do
                v5.Enabled = true
            end

            t1 = {}
        end
    },
    hideGuis = {
        Function = function(_, _) -- Function | line: 64
            -- upvalues: HDAdminMain (copy), t1 (ref)
            for _, child in pairs(HDAdminMain.playerGui:GetChildren()) do
                if child:IsA("ScreenGui") and child.Name ~= "Chat" and child.Name ~= "HDAdminInterface" then
                    if child.Enabled == true then
                        local t8 = t1

                        t8[child] = true
                    end

                    child.Enabled = false
                end
            end
        end
    },
    view = {
        Function = function(p11, p12, p13) -- Function | line: 81
            -- upvalues: HDAdminMain (copy)
            local v6 = p12[1]
            local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid(v6)
            local v7 = math.random(1, 1E+06)

            p13.clientViewingId = v7

            if v6 == p11 then
                p13.UnFunction(p11, p12, p13)
            elseif Humanoid then
                local v8 = math.random(1, 1E+06)

                v6:SetAttribute("HDViewingId", v8)
                HDAdminMain:GetModule("cf"):SetCameraSubject(Humanoid)
                v6:GetPropertyChangedSignal("Parent"):Once(function() -- line: 94
                    -- upvalues: p11 (copy), p12 (copy), p13 (copy), v6 (copy), v7 (copy), v8 (copy)
                    if v7 == p13.clientViewingId and v6:GetAttribute("HDViewingId") == v8 then
                        p13.UnFunction(p11, p12, p13)
                    end
                end)
                v6.CharacterAdded:Once(function() -- line: 102
                    -- upvalues: p11 (copy), p12 (copy), p13 (copy), v6 (copy), v7 (copy)
                    if v7 ~= p13.clientViewingId then
                        return
                    end

                    if not v6.Character then
                        v6.CharacterAdded:Wait()
                    end

                    task.wait()
                    p13.Function(p11, p12, p13)
                end)
            end
        end,
        UnFunction = function(p14, _, p16) -- UnFunction | line: 112
            -- upvalues: HDAdminMain (copy)
            local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid(p14)

            if Humanoid then
                HDAdminMain:GetModule("cf"):SetCameraSubject(Humanoid)
                p16.clientViewingId = nil
            end
        end
    },
    nightVision = {
        Function = function(_, _) -- Function | line: 126
            -- upvalues: HDAdminMain (copy)
            for _, child in pairs(HDAdminMain.players:GetChildren()) do
                local Head = HDAdminMain:GetModule("cf"):GetHead(child)

                if child.Name ~= HDAdminMain.player.Name and Head then
                    for _, child in pairs(child.Character:GetChildren()) do
                        if child:IsA("BasePart") and child:FindFirstChild("HDNightVision") == nil then
                            for i = 1, 6 do
                                local clone = HDAdminMain.client.Assets.NightVision:Clone()

                                clone.Parent = child
                                clone.Face = i - 1
                                clone.Name = "HDAdminNightVision"
                            end
                        end
                    end

                    local clone = HDAdminMain.client.Assets.Nickname:Clone()

                    clone.TextLabel.Text = child.Name
                    clone.Parent = Head
                    clone.Name = "HDAdminNightVision"
                end
            end
        end,
        UnFunction = function(_, _) -- UnFunction | line: 147
            -- upvalues: HDAdminMain (copy)
            for _, child in pairs(HDAdminMain.players:GetChildren()) do
                if child.Character then
                    for _, descendant in pairs(child.Character:GetDescendants()) do
                        if descendant.Name == "HDAdminNightVision" then
                            descendant:Destroy()
                        end
                    end
                end
            end
        end
    },
    cmdbar = {
        Function = function(_, _) -- Function | line: 165
            -- upvalues: HDAdminMain (copy)
            HDAdminMain:GetModule("CmdBar"):OpenCmdBar()
        end
    },
    cmdbar2 = {
        Function = function(_, _) -- Function | line: 175
            -- upvalues: HDAdminMain (copy)
            HDAdminMain:GetModule("cf"):CreateNewCommandMenu("cmdbar2", {}, 2)
        end
    },
    laserEyes = {
        DisplayLaser = function(p25, p26) -- DisplayLaser | line: 185
            local LeftBeam = p25 and p25:FindFirstChild("LeftBeam")

            if not LeftBeam then
                return
            end

            LeftBeam.Enabled = p26
            p25.RightBeam.Enabled = p26
            p25.MidAttachment.GlowHit.Enabled = p26
        end,
        Activate = function(p27) -- Activate | line: 193
            -- upvalues: HDAdminMain (copy)
            local Name = p27.Name
            local Head = HDAdminMain:GetModule("cf"):GetHead()
            local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid()
            local HRP = HDAdminMain:GetModule("cf"):GetHRP()

            if Head and Humanoid and HDAdminMain.mouseDown then
                local HDLaserTarget = Head.Parent:FindFirstChild("HDLaserTarget")
                local Neck = HDAdminMain:GetModule("cf"):GetNeck()
                local v9 = Humanoid.RigType == Enum.HumanoidRigType.R6

                Head.Parent.PrimaryPart = HRP

                if Neck and HDLaserTarget then
                    local v10 = tick() - 1
                    local cf = HDAdminMain:GetModule("cf")
                    local NeckOffset = cf:GetNeckOffset(Neck)
                    local PrimaryPart = Head.Parent.PrimaryPart
                    local Y = NeckOffset.Position.Y
                    local Fire = HDLaserTarget.MidAttachment2.Fire
                    local Sparks = HDLaserTarget.MidAttachment.Sparks
                    local Sizzle, Sizzle2 = HDAdminMain.audio.Sizzle, HDAdminMain.audio.Sizzle2

                    Sizzle:Play()
                    p27.DisplayLaser(HDLaserTarget, true)

                    local n1 = 0
                    local v11 = false

                    repeat
                        local MousePoint, MousePoint2 = HDAdminMain:GetModule("cf"):GetMousePoint(HDAdminMain.lastHitPosition)
                        local v12 = CFrame.new(MousePoint2, Head.Position)
                        local v13 = HDAdminMain.player:DistanceFromCharacter(v12.p)
                        local v14 = false

                        if v13 > 30 then
                            v12 *= CFrame.new(0, 0, 30 - v13)
                            v14 = true
                        end

                        HDLaserTarget.CFrame = v12

                        local HeadPosition = Head.Position
                        local HDLaserTargetPosition = HDLaserTarget.Position
                        local Unit = (Vector3.new(HDLaserTargetPosition.X, HeadPosition.Y, HDLaserTargetPosition.Z) - Head.Position).Unit

                        if Head.Parent.PrimaryPart == nil then
                            Head.Parent.PrimaryPart = Head.parent.HumanoidRootPart
                        end

                        local v15 = CFrame.new(Vector3.new(), PrimaryPart.CFrame:VectorToObjectSpace(Unit))
                        local v16 = if v9 then v15 * CFrame.new(0, 1, 0) * CFrame.fromEulerAnglesXYZ(1.5707963267948966, 3.141592653589793, 0) else v15 * CFrame.new(0, n1, 0)

                        if not v11 then
                            n1 -= v16.Position.Y - Y
                            v11 = true
                            v16 *= CFrame.new(0, n1, 0)
                        end

                        cf:SetNeckOffset(Neck, v16)

                        if v10 < tick() - 0.6 then
                            v10 = tick()
                            HDAdminMain:GetModule("cf"):ReplicateEffect(p27.Name, {
                                v12,
                                v16
                            })
                        end

                        if MousePoint and not v14 and (MousePoint.Parent:FindFirstChild("Humanoid") or MousePoint.Name == "Handle") then
                            Fire.Enabled = true
                            Sparks.Enabled = true

                            if not Sizzle2.Playing then
                                Sizzle2:Play()
                            end
                        else
                            Fire.Enabled = false
                            Sparks.Enabled = false

                            if Sizzle2.Playing then
                                Sizzle2:Stop()
                            end
                        end

                        wait()
                    until not HDAdminMain.mouseDown or not HDAdminMain.commandsActive[Name] or not Head or not Head.Parent

                    cf:SetNeckOffset(Neck, NeckOffset)
                    p27.DisplayLaser(HDLaserTarget, false)
                    Fire.Enabled = false
                    Sparks.Enabled = false
                    Sizzle:Stop()
                    Sizzle2:Stop()
                end
            end

            HDAdminMain.commandsActive[Name] = nil
        end,
        ReplicationEffect = function(p28, p29, p30) -- ReplicationEffect | line: 284
            -- upvalues: HDAdminMain (copy), t2 (copy), t3 (copy), v1 (copy)
            local v17 = p29[1]
            local v18 = p29[2]
            local Head = HDAdminMain:GetModule("cf"):GetHead(p28)
            local HDLaserTarget, Neck, cf, v19

            if Head then
                HDLaserTarget = Head.Parent:FindFirstChild("HDLaserTarget")
                Neck = HDAdminMain:GetModule("cf"):GetNeck(p28)
                cf = HDAdminMain:GetModule("cf")

                if HDLaserTarget and Neck then
                    if t2[p28] then
                        t2[p28] += 1
                    else
                        t2[p28] = 1
                        t3[p28] = cf:GetNeckOffset(Neck)

                        local v20 = math.random(10, 40) - 15

                        HDLaserTarget.CFrame = v17 * CFrame.new(0, 0, v20)
                        cf:SetNeckOffset(Neck, v18)
                        HDLaserTarget.MidAttachment.GlowHit.Rate = 50
                        p30.DisplayLaser(HDLaserTarget, true)
                    end

                    v19 = false
                else
                    v19 = true
                end
            else
                v19 = true
            end

            if v19 then
                return
            end

            HDAdminMain.tweenService:Create(HDLaserTarget, v1, {
                CFrame = v17
            }):Play()
            cf:TweenNeckOffset(Neck, v18, v1)
            wait(0.7)
            t2[p28] -= 1

            if not (t2[p28] <= 0) then
                return
            end

            p30.DisplayLaser(HDLaserTarget, false)

            local v21 = t3[p28]

            cf:SetNeckOffset(Neck, v21)
            task.delay(0.1, function() -- line: 315
                -- upvalues: Neck (ref), cf (ref), v21 (copy)
                cf:SetNeckOffset(Neck, v21)
            end)
            t3[p28] = nil
            t2[p28] = nil
        end
    },
    warp = {
        Function = function(_, _) -- Function | line: 331
            -- upvalues: HDAdminMain (copy)
            local n2 = 0.995
            local n3 = -0.005

            repeat
                HDAdminMain.runService.RenderStepped:Wait()

                if n2 < 0.005 then
                    n2 = 0.005
                    n3 = 0.005
                elseif n2 > 1 then
                    n2 = 1
                    n3 = -0.005
                end

                HDAdminMain.camera.CFrame = HDAdminMain.camera.CFrame * CFrame.new(0, 0, 0, n2, 0, 0, 0, n2, 0, 0, 0, 1)
                n2 += n3
            until n2 > 1
        end
    },
    fly = {
        Activate = function(p33) -- Activate | line: 355
            -- upvalues: HDAdminMain (copy)
            HDAdminMain:GetModule("FlyCommand"):Fly(p33.Name)
        end
    },
    fly2 = {
        Activate = function(p34) -- Activate | line: 365
            -- upvalues: HDAdminMain (copy)
            HDAdminMain:GetModule("FlyCommand"):Fly(p34.Name)
        end
    },
    noclip = {
        Activate = function(p35) -- Activate | line: 375
            -- upvalues: HDAdminMain (copy)
            local Name = p35.Name
            local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid()
            local HRP = HDAdminMain:GetModule("cf"):GetHRP()

            if Humanoid and HRP then
                local v22 = tick()

                HRP.Anchored = true
                Humanoid.PlatformStand = true

                repeat
                    wait()

                    local v23 = tick() - v22
                    local unit = (HDAdminMain.camera.Focus.p - HDAdminMain.camera.CFrame.p).unit
                    local NextMovement = HDAdminMain:GetModule("cf"):GetNextMovement(v23, HDAdminMain.commandSpeeds[Name])
                    local HRPPosition = HRP.Position

                    HRP.CFrame = CFrame.new(HRPPosition, HRPPosition + unit) * NextMovement
                    v22 = tick()
                until not HDAdminMain.commandsActive[Name]

                HRP.Anchored = false
                HRP.Velocity = Vector3.new()
                Humanoid.PlatformStand = false
            end
        end
    },
    noclip2 = {
        Activate = function(p36) -- Activate | line: 406
            -- upvalues: HDAdminMain (copy)
            HDAdminMain:GetModule("FlyCommand"):Fly(p36.Name, true)
        end
    },
    clip = {
        Function = function(_, _, _) -- Function | line: 416
            -- upvalues: HDAdminMain (copy)
            HDAdminMain:GetModule("cf"):DeactivateCommand("noclip")
        end
    },
    boing = {
        ExpandTime = 4,
        ExpandAmount = 3,
        EndBoing = {},
        Function = function(p40, p41, p42) -- Function | line: 429
            -- upvalues: HDAdminMain (copy)
            local v24 = p41[1]
            local Head = HDAdminMain:GetModule("cf"):GetHead(v24)
            local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid(v24)

            if Head and Humanoid and not p42.UnFunction(p40, p41, p42) then
                local Mesh = Head:FindFirstChild("Mesh")

                if Mesh then
                    local t21 = {}
                    local Character = v24.Character

                    for _, child in pairs(Character:GetChildren()) do
                        if child:IsA("Accessory") then
                            table.insert(t21, child)
                            child.Parent = nil
                        end
                    end

                    local Scale = Mesh.Scale

                    HDAdminMain.tweenService:Create(Mesh, TweenInfo.new(p42.ExpandTime, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
                        Scale = Vector3.new(Scale.X, Scale.Y * p42.ExpandAmount, Scale.Z)
                    }):Play()

                    local BindableEvent = Instance.new("BindableEvent")

                    p42.EndBoing[v24] = BindableEvent
                    HDAdminMain:GetModule("cf"):WaitForEvent(BindableEvent, Humanoid.Died, v24.CharacterAdded)
                    p42.EndBoing[v24] = nil
                    BindableEvent:Destroy()

                    local v27 = HDAdminMain.tweenService:Create(Mesh, TweenInfo.new(2, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
                        Scale = Scale
                    })

                    v27:Play()
                    v27.Completed:Wait()

                    for _, v28 in pairs(t21) do
                        if Character then
                            v28.Parent = Character
                        else
                            v28:Destroy()
                        end
                    end
                end
            end
        end,
        UnFunction = function(_, p44, p45) -- UnFunction | line: 469
            local v29 = p44[1]
            local v30 = p45.EndBoing[v29]

            if v30 then
                v30:Fire()

                return true
            end
        end
    }
}

for v31, v32 in pairs(t4) do
    v32.Name = v31
end

return t4
