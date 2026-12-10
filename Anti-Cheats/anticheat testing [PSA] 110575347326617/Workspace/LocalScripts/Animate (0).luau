-- Path: 𘏢扩𖮃䱽慃賘韎.IIIllllllIIllllllllI.Animate
-- https://lua.expert

local Parent = script.Parent
local Torso = Parent:WaitForChild("Torso")
local v1 = Torso:WaitForChild("Right Shoulder")
local v2 = Torso:WaitForChild("Left Shoulder")
local v3 = Torso:WaitForChild("Right Hip")
local v4 = Torso:WaitForChild("Left Hip")

Torso:WaitForChild("Neck")

local Humanoid = Parent:WaitForChild("Humanoid")
local v5 = "Standing"

local function v6() -- line: 15
    return UserSettings():IsUserFeatureEnabled("UserAnimateRemoveEmoteChatHook")
end

local ok, result = pcall(v6)
local v7 = ok and result

local function getRigScale() -- line: 23
    -- upvalues: Parent (copy)
    return Parent:GetScale()
end

local v8 = ""
local anim, track, v9
local n1 = 1
local t1 = {}
local t2 = {
    idle = {
        {
            id = "http://www.roblox.com/asset/?id=180435571",
            weight = 9
        },
        {
            id = "http://www.roblox.com/asset/?id=180435792",
            weight = 1
        }
    },
    walk = {
        {
            id = "http://www.roblox.com/asset/?id=180426354",
            weight = 10
        }
    },
    run = {
        {
            id = "run.xml",
            weight = 10
        }
    },
    jump = {
        {
            id = "http://www.roblox.com/asset/?id=125750702",
            weight = 10
        }
    },
    fall = {
        {
            id = "http://www.roblox.com/asset/?id=180436148",
            weight = 10
        }
    },
    climb = {
        {
            id = "http://www.roblox.com/asset/?id=180436334",
            weight = 10
        }
    },
    sit = {
        {
            id = "http://www.roblox.com/asset/?id=178130996",
            weight = 10
        }
    },
    toolnone = {
        {
            id = "http://www.roblox.com/asset/?id=182393478",
            weight = 10
        }
    },
    toolslash = {
        {
            id = "http://www.roblox.com/asset/?id=129967390",
            weight = 10
        }
    },
    toollunge = {
        {
            id = "http://www.roblox.com/asset/?id=129967478",
            weight = 10
        }
    },
    wave = {
        {
            id = "http://www.roblox.com/asset/?id=128777973",
            weight = 10
        }
    },
    point = {
        {
            id = "http://www.roblox.com/asset/?id=128853357",
            weight = 10
        }
    },
    dance1 = {
        {
            id = "http://www.roblox.com/asset/?id=182435998",
            weight = 10
        },
        {
            id = "http://www.roblox.com/asset/?id=182491037",
            weight = 10
        },
        {
            id = "http://www.roblox.com/asset/?id=182491065",
            weight = 10
        }
    },
    dance2 = {
        {
            id = "http://www.roblox.com/asset/?id=182436842",
            weight = 10
        },
        {
            id = "http://www.roblox.com/asset/?id=182491248",
            weight = 10
        },
        {
            id = "http://www.roblox.com/asset/?id=182491277",
            weight = 10
        }
    },
    dance3 = {
        {
            id = "http://www.roblox.com/asset/?id=182436935",
            weight = 10
        },
        {
            id = "http://www.roblox.com/asset/?id=182491368",
            weight = 10
        },
        {
            id = "http://www.roblox.com/asset/?id=182491423",
            weight = 10
        }
    },
    laugh = {
        {
            id = "http://www.roblox.com/asset/?id=129423131",
            weight = 10
        }
    },
    cheer = {
        {
            id = "http://www.roblox.com/asset/?id=129423030",
            weight = 10
        }
    }
}
local t3 = {
    "dance1",
    "dance2",
    "dance3"
}
local t4 = {
    wave = false,
    point = false,
    dance1 = true,
    dance2 = true,
    dance3 = true,
    laugh = false,
    cheer = false
}

function configureAnimationSet(p1, p2) -- line: 99
    -- upvalues: t1 (copy)
    if t1[p1] ~= nil then
        for _, v10 in pairs(t1[p1].connections) do
            v10:disconnect()
        end
    end

    t1[p1] = {}
    t1[p1].count = 0
    t1[p1].totalWeight = 0
    t1[p1].connections = {}

    local v11 = script:FindFirstChild(p1)

    if v11 ~= nil then
        table.insert(t1[p1].connections, v11.ChildAdded:connect(function(_) -- line: 114
            -- upvalues: p1 (copy), p2 (copy)
            configureAnimationSet(p1, p2)
        end))
        table.insert(t1[p1].connections, v11.ChildRemoved:connect(function(_) -- line: 115
            -- upvalues: p1 (copy), p2 (copy)
            configureAnimationSet(p1, p2)
        end))

        local n2 = 1

        for _, child in pairs(v11:GetChildren()) do
            if child:IsA("Animation") then
                table.insert(t1[p1].connections, child.Changed:connect(function(_) -- line: 119
                    -- upvalues: p1 (copy), p2 (copy)
                    configureAnimationSet(p1, p2)
                end))
                t1[p1][n2] = {}
                t1[p1][n2].anim = child

                local Weight = child:FindFirstChild("Weight")

                if Weight ~= nil then
                    t1[p1][n2].weight = Weight.Value
                else
                    t1[p1][n2].weight = 1
                end

                t1[p1].count = t1[p1].count + 1
                t1[p1].totalWeight = t1[p1].totalWeight + t1[p1][n2].weight
                n2 += 1
            end
        end
    end

    if t1[p1].count <= 0 then
        for v15, v16 in pairs(p2) do
            t1[p1][v15] = {}
            t1[p1][v15].anim = Instance.new("Animation")
            t1[p1][v15].anim.Name = p1
            t1[p1][v15].anim.AnimationId = v16.id
            t1[p1][v15].weight = v16.weight
            t1[p1].count = t1[p1].count + 1
            t1[p1].totalWeight = t1[p1].totalWeight + v16.weight
        end
    end
end

function scriptChildModified(p6) -- line: 152
    -- upvalues: t2 (copy)
    local v17 = t2[p6.Name]

    if v17 ~= nil then
        configureAnimationSet(p6.Name, v17)
    end
end

script.ChildAdded:connect(scriptChildModified)
script.ChildRemoved:connect(scriptChildModified)

local Animator = if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil

if Animator then
    local PlayingAnimationTracks = Animator:GetPlayingAnimationTracks()

    for _, v18 in ipairs(PlayingAnimationTracks) do
        v18:Stop(0)
        v18:Destroy()
    end
end

for v19, v20 in pairs(t2) do
    configureAnimationSet(v19, v20)
end

local v21 = "None"
local n3 = 0
local n4 = 0

function stopAllAnimations() -- line: 193
    -- upvalues: v8 (ref), anim (ref), track (ref), v9 (ref), t4 (copy)
    local v22 = v8

    if t4[v22] ~= nil and t4[v22] == false then
        v22 = "idle"
    end

    v8 = ""
    anim = nil

    if v9 ~= nil then
        v9:disconnect()
    end

    if track ~= nil then
        track:Stop()
        track:Destroy()
        track = nil
    end

    return v22
end

function setAnimationSpeed(p7) -- line: 215
    -- upvalues: track (ref), n1 (ref)
    if p7 == n1 then
        return
    end

    n1 = p7
    track:AdjustSpeed(n1)
end

function keyFrameReachedFunc(p8) -- line: 222
    -- upvalues: Humanoid (copy), v8 (ref), n1 (ref), t4 (copy)
    if p8 ~= "End" then
        return
    end

    local v24 = v8

    if t4[v24] ~= nil and t4[v24] == false then
        v24 = "idle"
    end

    local v25 = n1

    playAnimation(v24, 0, Humanoid)
    setAnimationSpeed(v25)
end

function playAnimation(p9, p10, p11) -- line: 238
    -- upvalues: v8 (ref), anim (ref), track (ref), v9 (ref), n1 (ref), t1 (copy)
    local v26 = math.random(1, t1[p9].totalWeight)
    local n5 = 1

    while t1[p9][n5].weight < v26 do
        v26 -= t1[p9][n5].weight
        n5 += 1
    end

    local anim2 = t1[p9][n5].anim

    if anim2 == anim then
        return
    end

    if track ~= nil then
        track:Stop(p10)
        track:Destroy()
    end

    n1 = 1
    track = p11:LoadAnimation(anim2)
    track.Priority = Enum.AnimationPriority.Core
    track:Play(p10)
    v8 = p9
    anim = anim2

    if v9 ~= nil then
        v9:disconnect()
    end

    v9 = track.KeyframeReached:connect(keyFrameReachedFunc)
end

local v27 = ""
local track2, anim2, v28

function toolKeyFrameReachedFunc(p12) -- line: 287
    -- upvalues: Humanoid (copy), v27 (ref)
    if p12 == "End" then
        playToolAnimation(v27, 0, Humanoid)
    end
end

function playToolAnimation(p13, p14, p15, p16) -- line: 295
    -- upvalues: t1 (copy), v27 (ref), track2 (ref), anim2 (ref), v28 (ref)
    local v29 = math.random(1, t1[p13].totalWeight)
    local n6 = 1

    while t1[p13][n6].weight < v29 do
        v29 -= t1[p13][n6].weight
        n6 += 1
    end

    local anim = t1[p13][n6].anim

    if anim2 == anim then
        return
    end

    local v30

    if track2 ~= nil then
        track2:Stop()
        v30 = 0
        track2:Destroy()
    else
        v30 = p14
    end

    track2 = p15:LoadAnimation(anim)

    if p16 then
        track2.Priority = p16
    end

    track2:Play(v30)
    v27 = p13
    anim2 = anim
    v28 = track2.KeyframeReached:connect(toolKeyFrameReachedFunc)
end

function stopToolAnimations() -- line: 330
    -- upvalues: v27 (ref), track2 (ref), anim2 (ref), v28 (ref)
    local v31 = v27

    if v28 ~= nil then
        v28:disconnect()
    end

    v27 = ""
    anim2 = nil

    if track2 ~= nil then
        track2:Stop()
        track2:Destroy()
        track2 = nil
    end

    return v31
end

function onRunning(p17) -- line: 353
    -- upvalues: Parent (copy), Humanoid (copy), v5 (ref), v8 (ref), anim (ref), t4 (copy)
    local v32 = p17 / Parent:GetScale()

    if v32 > 0.01 then
        playAnimation("walk", 0.1, Humanoid)

        if anim and anim.AnimationId == "http://www.roblox.com/asset/?id=180426354" then
            setAnimationSpeed(v32 / 14.5)
        end

        v5 = "Running"
    elseif t4[v8] == nil then
        playAnimation("idle", 0.1, Humanoid)
        v5 = "Standing"
    end
end

function onDied() -- line: 370
    -- upvalues: v5 (ref)
    v5 = "Dead"
end

function onJumping() -- line: 374
    -- upvalues: Humanoid (copy), v5 (ref), n4 (ref)
    playAnimation("jump", 0.1, Humanoid)
    n4 = 0.3
    v5 = "Jumping"
end

function onClimbing(p18) -- line: 380
    -- upvalues: Parent (copy), Humanoid (copy), v5 (ref)
    local v33 = p18 / Parent:GetScale()

    playAnimation("climb", 0.1, Humanoid)
    setAnimationSpeed(v33 / 12)
    v5 = "Climbing"
end

function onGettingUp() -- line: 388
    -- upvalues: v5 (ref)
    v5 = "GettingUp"
end

function onFreeFall() -- line: 392
    -- upvalues: Humanoid (copy), v5 (ref), n4 (ref)
    if n4 <= 0 then
        playAnimation("fall", 0.3, Humanoid)
    end

    v5 = "FreeFall"
end

function onFallingDown() -- line: 399
    -- upvalues: v5 (ref)
    v5 = "FallingDown"
end

function onSeated() -- line: 403
    -- upvalues: v5 (ref)
    v5 = "Seated"
end

function onPlatformStanding() -- line: 407
    -- upvalues: v5 (ref)
    v5 = "PlatformStanding"
end

function onSwimming(p19) -- line: 411
    -- upvalues: v5 (ref)
    v5 = if p19 > 0 then "Running" else "Standing"
end

function getTool() -- line: 419
    -- upvalues: Parent (copy)
    for _, child in ipairs(Parent:GetChildren()) do
        if child.className == "Tool" then
            return child
        end
    end

    return nil
end

function getToolAnim(p20) -- line: 426
    for _, child in ipairs(p20:GetChildren()) do
        if child.Name == "toolanim" and child.className == "StringValue" then
            return child
        end
    end

    return nil
end

function animateTool() -- line: 435
    -- upvalues: Humanoid (copy), v21 (ref)
    if v21 == "None" then
        playToolAnimation("toolnone", 0.1, Humanoid, Enum.AnimationPriority.Idle)
    elseif v21 == "Slash" then
        playToolAnimation("toolslash", 0, Humanoid, Enum.AnimationPriority.Action)
    elseif v21 == "Lunge" then
        playToolAnimation("toollunge", 0, Humanoid, Enum.AnimationPriority.Action)
    end
end

function moveSit() -- line: 453
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy)
    v1.MaxVelocity = 0.15
    v2.MaxVelocity = 0.15
    v1:SetDesiredAngle(1.57)
    v2:SetDesiredAngle(-1.57)
    v3:SetDesiredAngle(1.57)
    v4:SetDesiredAngle(-1.57)
end

local n7 = 0

function move(p21) -- line: 464
    -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), Humanoid (copy), v5 (ref), v21 (ref), n3 (ref), n4 (ref), anim2 (ref), n7 (ref)
    local v34 = p21 - n7

    n7 = p21

    if n4 > 0 then
        n4 -= v34
    end

    if v5 == "FreeFall" and n4 <= 0 then
        playAnimation("fall", 0.3, Humanoid)

        local v35 = getTool()

        if v35 and v35:FindFirstChild("Handle") then
            local v36 = getToolAnim(v35)

            if v36 then
                v21 = v36.Value
                v36.Parent = nil
                n3 = p21 + 0.3
            end

            if n3 < p21 then
                n3 = 0
                v21 = "None"
            end

            animateTool()
        else
            stopToolAnimations()
            v21 = "None"
            anim2 = nil
            n3 = 0
        end
    elseif v5 == "Seated" then
        playAnimation("sit", 0.5, Humanoid)
    else
        local v38, v39

        if v5 == "Running" then
            v39 = 1
            v38 = false
            playAnimation("walk", 0.1, Humanoid)
        elseif v5 == "Dead" or v5 == "GettingUp" or v5 == "FallingDown" or v5 == "Seated" or v5 == "PlatformStanding" then
            v39 = 0.1
            v38 = true
            stopAllAnimations()
        else
            v39 = 1
            v38 = false
        end

        local n8 = 1

        if v38 then
            local v41 = v39 * math.sin(p21 * n8)

            v1:SetDesiredAngle(v41 + 0)
            v2:SetDesiredAngle(v41 - 0)
            v3:SetDesiredAngle(-v41)
            v4:SetDesiredAngle(-v41)
        end

        local v42 = getTool()

        if v42 and v42:FindFirstChild("Handle") then
            local v43 = getToolAnim(v42)

            if v43 then
                v21 = v43.Value
                v43.Parent = nil
                n3 = p21 + 0.3
            end

            if n3 < p21 then
                n3 = 0
                v21 = "None"
            end

            animateTool()
        else
            stopToolAnimations()
            v21 = "None"
            anim2 = nil
            n3 = 0
        end
    end
end

Humanoid.Died:connect(onDied)
Humanoid.Running:connect(onRunning)
Humanoid.Jumping:connect(onJumping)
Humanoid.Climbing:connect(onClimbing)
Humanoid.GettingUp:connect(onGettingUp)
Humanoid.FreeFalling:connect(onFreeFall)
Humanoid.FallingDown:connect(onFallingDown)
Humanoid.Seated:connect(onSeated)
Humanoid.PlatformStanding:connect(onPlatformStanding)
Humanoid.Swimming:connect(onSwimming)

if not v7 then
    game:GetService("Players").LocalPlayer.Chatted:connect(function(p22) -- line: 542
        -- upvalues: Humanoid (copy), v5 (ref), t3 (copy), t4 (copy)
        local v45 = if p22 == "/e dance" then t3[math.random(1, #t3)]
            elseif string.sub(p22, 1, 3) == "/e " then string.sub(p22, 4)
            elseif string.sub(p22, 1, 7) == "/emote " then string.sub(p22, 8)
            else ""

        if v5 == "Standing" and t4[v45] ~= nil then
            playAnimation(v45, 0.1, Humanoid)
        end
    end)
end

script:WaitForChild("PlayEmote").OnInvoke = function(p23) -- line: 559
    -- upvalues: Humanoid (copy), v5 (ref), track (ref), t4 (copy)
    if v5 ~= "Standing" then
        return
    end

    if t4[p23] == nil then
        return false
    end

    playAnimation(p23, 0.1, Humanoid)

    return true, track
end

playAnimation("idle", 0.1, Humanoid)
v5 = "Standing"

while Parent.Parent ~= nil do
    local _, v46 = wait(0.1)

    move(v46)
end
