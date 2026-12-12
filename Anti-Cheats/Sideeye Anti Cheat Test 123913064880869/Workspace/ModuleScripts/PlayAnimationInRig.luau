-- Path: Workspace.Folder.TimePlayedLeaderboard.First Place Avatar.PlayAnimationInRig
-- https://lua.expert

local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")

if not (script.Parent and script.Parent.Parent) then
    return {}
end

local Settings = script.Parent.Parent:FindFirstChild("Settings")
local Settings2 = require(Settings)

local function bool(p1, p2) -- line: 16
    if typeof(p1) == "boolean" then
        return p1
    end

    return p2
end

local DO_DEBUG = Settings2.DO_DEBUG

if typeof(DO_DEBUG) ~= "boolean" then
    DO_DEBUG = false
end

local t1 = {
    warn = function(...) -- warn | line: 27
        -- upvalues: DO_DEBUG (ref)
        if DO_DEBUG then
            warn("TopTimePlayed Board:", ...)
        end
    end,
    log = function(...) -- log | line: 29
        -- upvalues: DO_DEBUG (ref)
        if DO_DEBUG then
            print("TopTimePlayed Board:", ...)
        end
    end
}
local t2 = {}

local function getUsernameAsync(p3) -- line: 34
    -- upvalues: Players (copy), t1 (copy), t2 (copy)
    if t2[p3] then
        return t2[p3]
    end

    local function v1() -- line: 38
        -- upvalues: p3 (copy), Players (copy)
        return Players:GetNameFromUserIdAsync(p3)
    end

    local ok, result = pcall(v1)

    if ok then
        t2[p3] = result

        return result
    end

    t1.warn(("Error retrieving username of userid %d. Cause: %s"):format(p3, result))

    return "Name not found"
end

local t3 = {
    currentId = -1,
    animation = script.Parent:FindFirstChild("AnimationToPlay"),
    tag = script.Parent:FindFirstChild("FirstPlaceTag"),
    pedestal = script.Parent:FindFirstChild("Pedestal"),
    rig = script.Parent:FindFirstChild("Rig")
}

t3.rigCopy = t3.rig:Clone()
t3.rigCopyStorage = ServerStorage:FindFirstChild("TopTimePlayedLeaderboard_DancingRigStorage")

if not t3.rigCopyStorage then
    t3.rigCopyStorage = Instance.new("Folder")
    t3.rigCopyStorage.Name = "TopTimePlayedLeaderboard_DancingRigStorage"
    t3.rigCopyStorage.Parent = ServerStorage
end

t3.rigCopy.Parent = t3.rigCopyStorage
t3.animationTrack = nil

function t3.StopAnimationTrack() -- line: 68
    -- upvalues: t3 (copy)
    if t3.animationTrack then
        t3.animationTrack:Stop()
        t3.animationTrack = nil
    end
end

function t3.AnimateRig() -- line: 76
    -- upvalues: t3 (copy)
    t3.StopAnimationTrack()
    t3.humanoid = t3.rig.Humanoid
    t3.rigAnimator = t3.humanoid.Animator
    t3.animationTrack = t3.rigAnimator:LoadAnimation(t3.animation)

    if t3.animationTrack then
        t3.animationTrack.Looped = true
        t3.animationTrack:Play()
    end
end

function t3.SetRigHumanoidDescription(p4, p5) -- line: 88
    -- upvalues: Players (copy), t1 (copy), getUsernameAsync (copy), t3 (copy)
    if t3.currentId == p4 then
        t1.log("First place player did not change since last check. Will skip loading the avatar")
    else
        t3.currentId = p4
        t3.StopAnimationTrack()
        t3.rig:Destroy()
        t3.rig = t3.rigCopy:Clone()
        t3.rig.Parent = script.Parent
        t3.AnimateRig()
        task.spawn(function() -- line: 99
            -- upvalues: p4 (copy), p5 (copy), Players (copy), t1 (copy), getUsernameAsync (copy), t3 (copy)
            local v2
            local n1 = 0
            local v3 = false

            repeat
                n1 += 1

                local function v4() -- line: 107
                    -- upvalues: v2 (ref), p4 (copy), Players (copy), getUsernameAsync (copy), t3 (copy)
                    local HumanoidDescriptionFromUserId = Players:GetHumanoidDescriptionFromUserId(p4)

                    t3.humanoid:ApplyDescriptionResetAsync(HumanoidDescriptionFromUserId)
                    v2 = getUsernameAsync(p4)
                end

                local ok, result = pcall(v4)

                if ok then
                    local clone = t3.tag:Clone()

                    clone.Enabled = true
                    clone.Parent = t3.rig.Head
                    t3.humanoid.DisplayName = v2

                    if p5 then
                        t3.FitCharacterToPedestal()
                    end

                    v3 = true
                else
                    t1.warn(("Failed to get humanoid description/username of userid %d. Cause: %s"):format(p4, result))
                    task.wait(5)
                end
            until n1 >= 3 or v3 == true
        end)
    end
end

function t3.FitCharacterToPedestal() -- line: 131
    -- upvalues: t3 (copy)
    if t3.rig.PrimaryPart then
        local function setPivotToFoot(p6) -- line: 166
            local LeftFoot = p6:FindFirstChild("LeftFoot")
            local v5 = p6:FindFirstChild("Left Leg")
            local LeftFootAttachment = if LeftFoot then LeftFoot:FindFirstChild("LeftFootAttachment") elseif v5 then v5:FindFirstChild("LeftFootAttachment") else nil

            if not LeftFootAttachment then
                return
            end

            local Pivot = p6:GetPivot()
            local v6 = Vector3.new(Pivot.Position.X, LeftFootAttachment.WorldPosition.Y, Pivot.Position.Z)
            local v7 = CFrame.new(v6) * Pivot.Rotation

            p6.PrimaryPart.PivotOffset = p6.PrimaryPart.CFrame:ToObjectSpace(v7)
        end

        setPivotToFoot(t3.rig)
        t3.rig:PivotTo(t3.pedestal:GetPivot())
    end
end

return t3
