-- Path: ReplicatedStorage.InfiniteYieldModel.Hawk.Holder.LocalScript
-- https://lua.expert

local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")[script.Parent.Name]
local LocalPlayer = game:GetService("Players").LocalPlayer
local v3 = v1:FindFirstChild(v2.Name)

v3:WaitForChild("mHit")

for _, child in pairs(v3:GetChildren()) do
    print(child.Name)
end

local Sync, LoopType, StopRemote, DamageRemote = v3.Sync, v3.LoopType, v3.StopRemote, v3.DamageRemote
local Movement, MoveType = v3.Movement, v3.MoveType

Character = v3[v2.Name]
RealRoot = workspace.Terrain:WaitForChild(v2.Name .. " tracker")
StopRemote.OnClientEvent:Connect(function() -- line: 25
    -- upvalues: v2 (copy), LocalPlayer (copy)
    if LocalPlayer == v2 then
        for _, child in pairs(LocalPlayer.PlayerGui:GetChildren()) do
            if child.Name == "ScreenGui" or child.Name == "Weapon GUI" then
                child:Destroy()
            end
        end
    end

    Character:Remove()

    if script.Parent.Parent:FindFirstChild("Holder") then
        script.Parent.Parent:FindFirstChild("Holder"):Remove()
    end

    print("Script Disabled Sucessfully")
    script.Parent:Remove()
    game:GetService("RunService").Heartbeat:wait()
    print("Possible Error")
    script.Disabled = true
end)

if LocalPlayer == v2 then
    local Mouse = v2:GetMouse()
    local Heartbeat = game:GetService("RunService").Heartbeat
    local Mouse2, MouseInfo = v3.Mouse, v3.MouseInfo

    Mouse.KeyDown:Connect(function(p1) -- line: 50
        -- upvalues: Mouse2 (copy)
        Mouse2:FireServer("KeyDown", p1)
    end)
    Mouse.KeyUp:Connect(function(p2) -- line: 53
        -- upvalues: Mouse2 (copy)
        Mouse2:FireServer("KeyUp", p2)
    end)
    Mouse.Button1Down:Connect(function(p3) -- line: 56
        -- upvalues: Mouse2 (copy)
        Mouse2:FireServer("MouseButton1Down", p3)
    end)
    Mouse.Button1Up:Connect(function(p4) -- line: 59
        -- upvalues: Mouse2 (copy)
        Mouse2:FireServer("MouseButton1Up", p4)
    end)
    spawn(function() -- line: 63
        -- upvalues: Mouse (copy), Heartbeat (copy), MouseInfo (copy)
        while true do
            for i = 1, 1000 do
                Heartbeat:wait()
                MouseInfo["r" .. i]:FireServer(Mouse.Hit, Mouse.Target)
            end
        end
    end)
end

local Mouse, _ = v3.Mouse, v3.MouseInfo
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent2 = Instance.new("BindableEvent")
local BindableEvent3 = Instance.new("BindableEvent")
local BindableEvent4 = Instance.new("BindableEvent")
local mHit, mTarget = v3.mHit, v3.mTarget
local t1 = {}

t1.KeyDown = BindableEvent.Event
t1.KeyUp = BindableEvent2.Event
t1.Button1Down = BindableEvent3.Event
t1.Button1Up = BindableEvent4.Event
Mouse.OnClientEvent:Connect(function(p5, ...) -- line: 90
    -- upvalues: BindableEvent (copy), BindableEvent2 (copy), BindableEvent3 (copy), BindableEvent4 (copy)
    if p5 == "KeyDown" then
        BindableEvent:Fire(...)
    end

    if p5 == "KeyUp" then
        BindableEvent2:Fire(...)
    end

    if p5 == "MouseButton1Down" then
        BindableEvent3:Fire(...)
    end

    if p5 == "MouseButton1Up" then
        BindableEvent4:Fire(...)
    end
end)
t1.Hit = mHit.Value
t1.Target = mTarget.Value

local OnClientEvent = Instance.new("Folder")

OnClientEvent.Name = "PlayerGui"
OnClientEvent.Parent = v2
OnClientEvent = Instance.new("Folder")
OnClientEvent.Name = "Backpack"
OnClientEvent.Parent = v2

local BindableEvent5 = Instance.new("BindableEvent", script)

BindableEvent5.Name = "ArtificialHB2"
script:WaitForChild("ArtificialHB2")
frame = 0.016666666666666666
tf = 0
allowframeloss = false
tossremainder = false
lastframe = tick()
script.ArtificialHB2:Fire()
game:GetService("RunService").Heartbeat:connect(function(p6, _) -- line: 123
    -- upvalues: BindableEvent5 (copy)
    tf = tf + p6

    if not (tf >= frame) then
        return
    end

    if allowframeloss then
        BindableEvent5:Fire()
    else
        for _ = 1, math.floor(tf / frame) do
            BindableEvent5:Fire()
        end
    end

    lastframe = tick()

    if tossremainder then
        tf = 0
    else
        tf = tf - frame * math.floor(tf / frame)
    end
end)

function BaseWait(p8) -- line: 143
    -- upvalues: Sync (copy), LoopType (copy), BindableEvent5 (copy)
    if p8 == 0 or p8 == nil then
        if LoopType.Value == "Server" then
            Sync.ChildAdded:wait()
        elseif LoopType.Value == "RenderStepped" then
            game:GetService("RunService").RenderStepped:wait()
        elseif LoopType.Value == "Stepped" then
            game:GetService("RunService").Stepped:wait()
        elseif LoopType.Value == "Heartbeat" then
            game:GetService("RunService").Heartbeat:wait()
        elseif LoopType.Value == "Custom" then
            BindableEvent5.Event:wait()
        end
    else
        for _ = 1, p8 do
            if LoopType.Value == "Server" then
                Sync.ChildAdded:wait()
            elseif LoopType.Value == "RenderStepped" then
                game:GetService("RunService").RenderStepped:wait()
            elseif LoopType.Value == "Stepped" then
                game:GetService("RunService").Stepped:wait()
            elseif LoopType.Value == "Heartbeat" then
                game:GetService("RunService").Heartbeat:wait()
            elseif LoopType.Value == "Custom" then
                BindableEvent5.Event:wait()
            end
        end
    end
end

swait = BaseWait
Swait = BaseWait
BindableEvent5.Event:Connect(function() -- line: 174
    -- upvalues: t1 (copy), mHit (copy), mTarget (copy)
    t1.Hit = mHit.Value
    t1.Target = mTarget.Value

    if Swait ~= BaseWait then
        Swait = BaseWait
    end

    if swait ~= BaseWait then
        swait = BaseWait
    end
end)
wait(0.2)
Cam = workspace.CurrentCamera

if LocalPlayer == v2 then
    Cam.CameraSubject = Character:FindFirstChildOfClass("Humanoid")
end

if LocalPlayer == v2 then
    game:GetService("RunService").RenderStepped:Connect(function() -- line: 208
        -- upvalues: v2 (copy)
        v2.Character = Character
        Cam.CameraSubject = Character:FindFirstChildOfClass("Humanoid")
    end)
end

Character.Parent = workspace
PlayerGui = v2.PlayerGui
Backpack = v2.Backpack
Humanoid = Character.Humanoid
RootPart = Character.HumanoidRootPart
Torso = Character.Torso
Head = Character.Head
RightArm = Character["Right Arm"]
LeftArm = Character["Left Arm"]
RightLeg = Character["Right Leg"]
LeftLeg = Character["Left Leg"]
RootJoint = RootPart.RootJoint
Neck = Torso.Neck
RightShoulder = Torso["Right Shoulder"]
LeftShoulder = Torso["Left Shoulder"]
RightHip = Torso["Right Hip"]
LeftHip = Torso["Left Hip"]

local Position = RootPart.Position

Instance.new("Sound", Torso)
IT = Instance.new
CF = CFrame.new
VT = Vector3.new
RAD = math.rad
C3 = Color3.new
UD2 = UDim2.new
BRICKC = BrickColor.new
ANGLES = CFrame.Angles
EULER = CFrame.fromEulerAnglesXYZ
COS = math.cos
ACOS = math.acos
SIN = math.sin
ASIN = math.asin
ABS = math.abs
MRANDOM = math.random
FLOOR = math.floor
Animation_Speed = 3
Frame_Speed = 0.016666666666666666
Frame_Speed = 0.0125

local v6 = CF(0, 0, 0) * ANGLES(RAD(-90), RAD(0), RAD(180))
local v7 = CF(0, 1, 0) * ANGLES(RAD(-90), RAD(0), RAD(180))
local v8 = CF(-0.5, 0, 0) * ANGLES(RAD(0), RAD(90), RAD(0))
local v9 = CF(0.5, 0, 0) * ANGLES(RAD(0), RAD(-90), RAD(0))
local v10 = "Idle"
local v11 = false
local v12 = IT("Sound", RootPart)
local v13 = false
local v14 = false
local n1 = 0
local v15 = false
local v16 = 2 / Animation_Speed
local Model = IT("Animation")

Model.Name = "Roblox Idle Animation"
Model.AnimationId = "http://www.roblox.com/asset/?id=180435571"
IT("ScreenGui", PlayerGui).Name = "BanishV3Gui"
Model = IT("Model")
Model.Name = "shackisgaylol"

local Model2 = IT("Model")

Model2.Name = "shackismegagaylol"

local v17 = IT("Folder", Model2)

v17.Name = "Effects"
IT("Folder", Model)
v17.Name = "Effects"

local Animate = Humanoid.Animator

Animate = Character:FindFirstChild("Animate")

local t2 = {}

ArtificialHB = Instance.new("BindableEvent", script)
ArtificialHB.Name = "ArtificialHB"
script:WaitForChild("ArtificialHB")
frame = Frame_Speed
tf = 0
allowframeloss = false
tossremainder = false
lastframe = tick()
script.ArtificialHB:Fire()
game:GetService("RunService").Heartbeat:connect(function(p9, _) -- line: 323
    tf = tf + p9

    if not (tf >= frame) then
        return
    end

    if allowframeloss then
        script.ArtificialHB:Fire()
    else
        for _ = 1, math.floor(tf / frame) do
            script.ArtificialHB:Fire()
        end
    end

    lastframe = tick()

    if tossremainder then
        tf = 0
    else
        tf = tf - frame * math.floor(tf / frame)
    end
end)

local t3 = {}
local v20

for _, descendant in pairs(Character:GetDescendants()) do
    if not descendant:IsA("BasePart") or descendant.Name == "Handle" then
        if descendant:IsA("JointInstance") then
            v20 = {
                descendant,
                descendant.Parent,
                nil,
                nil,
                nil
            }
            table.insert(t3, v20)
        end
    else
        if descendant ~= RootPart and descendant ~= Torso and descendant ~= Head and descendant ~= RightArm and descendant ~= LeftArm and descendant ~= RightLeg and descendant ~= LeftLeg then
            descendant.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
        end

        v20 = {
            descendant,
            descendant.Parent,
            descendant.Material,
            descendant.Color,
            descendant.Transparency
        }
        table.insert(t3, v20)
    end
end

local v22

for i = 1, #t3 do
    if t3[i] ~= nil then
        local v23 = t3[i]
        local v24 = v23[1]
        local v25 = v23[2]

        v22 = v23[3]
        v20 = v23[4]

        local v26 = v23[5]

        if v24.ClassName == "Part" and v24 ~= RootPart then
            v24.Material = v22
            v24.Color = v20
            v24.Transparency = v26
        end

        v24.AncestryChanged:Connect(function() -- line: 374
            -- upvalues: v24 (copy), v25 (copy)
            v24.Parent = v25
        end)
    end
end

function refit() -- line: 380
    -- upvalues: t3 (copy)
    Character.Parent = workspace

    for i = 1, #t3 do
        if t3[i] ~= nil then
            local v27 = t3[i]
            local v28 = v27[1]
            local v29 = v27[2]
            local v30 = v27[3]
            local v31 = v27[4]
            local v32 = v27[5]

            if v28:IsA("BasePart") and v28 ~= RootPart then
                v28.Material = v30
                v28.Color = v31
                v28.Transparency = v32 + EXTRATRANS
            end

            if v28.Parent ~= v29 then
                Humanoid:remove()
                v28.Parent = v29
                Humanoid = IT("Humanoid", Character)
            end
        end
    end
end

local v21 = function(p11, p12) -- line: 404
    local ManualWeld = Instance.new("ManualWeld")

    ManualWeld.Part0 = p11
    ManualWeld.Part1 = p12
    ManualWeld.C0 = CFrame.new()
    ManualWeld.C1 = p12.CFrame:inverse() * p11.CFrame
    ManualWeld.Parent = p11

    return ManualWeld
end

wait()

local v33

for _, child in pairs(Character:GetChildren()) do
    if child:IsA("Accessory") then
        child:Remove()
    end

    if child:FindFirstChild("face") then
        child:FindFirstChild("face"):Remove()
    end

    if child:IsA("Part") then
        child.Transparency = 1
    end

    if script:FindFirstChild(child.Name) then
        v22 = script[child.Name]
        v22.Parent = Character
        v22:SetPrimaryPartCFrame(child.CFrame)
        child.Transparency = 1

        for _, child2 in pairs(v22:GetChildren()) do
            if child2:IsA("BasePart") and child2.Name ~= "Base" then
                child2.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
                child2.Anchored = false
                v33 = Instance.new("ManualWeld")
                v33.Part0 = child
                v33.Part1 = child2
                v33.C0 = CFrame.new()
                v33.C1 = child2.CFrame:inverse() * child.CFrame
                v33.Parent = child
                child2.CanCollide = false
                child2.Locked = true
            end
        end
    end
end

for _, descendant in pairs(Character:GetDescendants()) do
    if descendant.Name == "a" and descendant.Parent.Name == "Torso" then
        descendant.BrickColor = BrickColor.new("Really black")
        wait(0.05)
        MAINCOLOR = descendant.Color
    end
end

function Raycast(p13, p14, p15, p16) -- line: 452
    return workspace:FindPartOnRay(Ray.new(p13, p14.unit * p15), p16)
end

function PositiveAngle(p17) -- line: 456
    if p17 >= 0 then
        return 0
    end

    return p17
end

function NegativeAngle(p18) -- line: 463
    if p18 <= 0 then
        return 0
    end

    return p18
end

function Swait(p19) -- line: 470
    if p19 == 0 or p19 == nil then
        ArtificialHB.Event:wait()
    else
        for _ = 1, p19 do
            ArtificialHB.Event:wait()
        end
    end
end

function CreateMesh(p20, p21, p22, p23, p24, p25, p26) -- line: 480
    local v34 = IT(p20)

    if p20 == "SpecialMesh" then
        v34.MeshType = p22

        if p23 ~= "nil" and p23 ~= "" then
            v34.MeshId = "http://www.roblox.com/asset/?id=" .. p23
        end

        if p24 ~= "nil" and p24 ~= "" then
            v34.TextureId = "http://www.roblox.com/asset/?id=" .. p24
        end
    end

    v34.Offset = p26 or VT(0, 0, 0)
    v34.Scale = p25
    v34.Parent = p21

    return v34
end

function CreatePart(p27, p28, p29, p30, p31, p32, p33, p34, p35) -- line: 497
    local Part = IT("Part")

    Part.formFactor = p27
    Part.Reflectance = p30
    Part.Transparency = p31
    Part.CanCollide = false
    Part.Locked = true
    Part.Anchored = true

    if p35 == false then
        Part.Anchored = false
    end

    Part.BrickColor = BRICKC((tostring(p32)))
    Part.Name = p33
    Part.Size = p34
    Part.Position = Torso.Position
    Part.Material = p29
    Part:BreakJoints()
    Part.Parent = p28

    return Part
end

local function weldBetween(p36, p37) -- line: 518
    local ManualWeld = Instance.new("ManualWeld")

    ManualWeld.Part0 = p36
    ManualWeld.Part1 = p37
    ManualWeld.C0 = CFrame.new()
    ManualWeld.C1 = p37.CFrame:inverse() * p36.CFrame
    ManualWeld.Parent = p36

    return ManualWeld
end

function QuaternionFromCFrame(p38) -- line: 529
    local _, _, _, v35, v36, v37, v38, v39, v40, v41, v42, v43 = p38:components()
    local v44 = v35 + v39 + v43

    if v44 > 0 then
        local v46 = math.sqrt(1 + v44)
        local v47 = 0.5 / v46

        return (v42 - v40) * v47, (v37 - v41) * v47, (v38 - v36) * v47, v46 * 0.5
    end

    local v48 = if v35 < v39 then 1 else 0

    if (if v48 ~= 0 or not v35 then v39 else v35) < v43 then
        v48 = 2
    end

    if v48 == 0 then
        local v50 = math.sqrt(v35 - v39 - v43 + 1)
        local v51 = 0.5 / v50

        return v50 * 0.5, (v38 + v36) * v51, (v41 + v37) * v51, (v42 - v40) * v51
    end

    if v48 == 1 then
        local v53 = math.sqrt(v39 - v43 - v35 + 1)
        local v54 = 0.5 / v53

        return (v36 + v38) * v54, v53 * 0.5, (v42 + v40) * v54, (v37 - v41) * v54
    end

    if v48 ~= 2 then
        return
    end

    local v56 = math.sqrt(v43 - v35 - v39 + 1)
    local v57 = 0.5 / v56

    return (v37 + v41) * v57, (v40 + v42) * v57, v56 * 0.5, (v38 - v36) * v57
end

function QuaternionToCFrame(p39, p40, p41, p42, p43, p44, p45) -- line: 559
    local v58 = p42 + p42
    local v59 = p43 + p43
    local v60 = p44 + p44
    local v61 = p45 * v58
    local v62 = p45 * v59
    local v63 = p45 * v60
    local v64 = p42 * v58
    local v65 = p42 * v59
    local v66 = p42 * v60
    local v67 = p43 * v59
    local v68 = p43 * v60
    local v69 = p44 * v60

    return CFrame.new(p39, p40, p41, 1 - (v67 + v69), v65 - v63, v66 + v62, v65 + v63, 1 - (v64 + v69), v68 - v61, v66 - v62, v68 + v61, 1 - (v64 + v67))
end

function QuaternionSlerp(p46, p47, p48) -- line: 571
    local v70 = p46[1] * p47[1] + p46[2] * p47[2] + p46[3] * p47[3] + p46[4] * p47[4]
    local v71
    local v72 = p48

    if v70 >= 1E-04 then
        if 1 - v70 > 1E-04 then
            local v73 = ACOS(v70)
            local v74 = 1 / SIN(v73)

            v71 = SIN((1 - p48) * v73) * v74
            v72 = SIN(p48 * v73) * v74
        else
            v71 = 1 - p48
        end
    elseif 1 + v70 > 1E-04 then
        local v75 = ACOS(-v70)
        local v76 = 1 / SIN(v75)

        v71 = SIN((p48 - 1) * v75) * v76
        v72 = SIN(p48 * v75) * v76
    else
        v71 = p48 - 1
    end

    return p46[1] * v71 + p47[1] * v72, p46[2] * v71 + p47[2] * v72, p46[3] * v71 + p47[3] * v72, p46[4] * v71 + p47[4] * v72
end

function Clerp(p49, p50, p51) -- line: 598
    local t4 = { QuaternionFromCFrame(p49) }
    local t5 = { QuaternionFromCFrame(p50) }
    local x, y, z = p49.x, p49.y, p49.z
    local x2, y2, z2 = p50.x, p50.y, p50.z
    local v77 = 1 - p51

    return QuaternionToCFrame(v77 * x + p51 * x2, v77 * y + p51 * y2, v77 * z + p51 * z2, QuaternionSlerp(t4, t5, p51))
end

function CreateFrame(p52, p53, p54, p55, p56, p57, p58, p59) -- line: 607
    local Frame = IT("Frame")

    Frame.BackgroundTransparency = p53
    Frame.BorderSizePixel = p54
    Frame.Position = p55
    Frame.Size = p56
    Frame.BackgroundColor3 = p57
    Frame.BorderColor3 = p58
    Frame.Name = p59
    Frame.Parent = p52

    return Frame
end

function CreateLabel(p60, p61, p62, p63, p64, p65, p66, p67, p68) -- line: 620
    local TextLabel = IT("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UD2(1, 0, 1, 0)
    TextLabel.Position = UD2(0, 0, 0, 0)
    TextLabel.TextColor3 = p62
    TextLabel.TextStrokeTransparency = p67
    TextLabel.TextTransparency = p65
    TextLabel.FontSize = p63
    TextLabel.Font = p64
    TextLabel.BorderSizePixel = p66
    TextLabel.TextScaled = false
    TextLabel.Text = p61
    TextLabel.Name = p68
    TextLabel.Parent = p60

    return TextLabel
end

function NoOutlines(p69) -- line: 639
    p69.TopSurface = 10
    p69.BottomSurface = 10
    p69.LeftSurface = 10
    p69.RightSurface = 10
    p69.FrontSurface = 10
    p69.BackSurface = 10
end

function CreateWeld(p70, p71, p72, p73, p74, p75, p76, p77, p78, p79, p80, p81, p82, p83, p84) -- line: 643
    local Weld = Instance.new("Weld")

    Weld.Parent = p70
    Weld.Part0 = p71
    Weld.Part1 = p72
    Weld.C1 = CFrame.new(p73, p74, p75) * CFrame.Angles(p76, p77, p78)
    Weld.C0 = CFrame.new(p79, p80, p81) * CFrame.Angles(p82, p83, p84)

    return Weld
end

function NewSound(p85) -- line: 654
    local v78 = "rbxassetid://" .. (p85.ID or 0)
    local v79 = p85.PARENT or RootPart
    local v80 = p85.VOLUME or 0.5
    local v81 = p85.PITCH or 1
    local v82 = p85.LOOP or false
    local v83 = p85.MAXDISTANCE or 100
    local v84 = p85.EMITTERSIZE or 10
    local v85 = p85.PLAYING or true
    local v86 = p85.PLAYONREMOVE or false
    local v87 = p85.DOESDEBRIS or true

    if v78 == "rbxassetid://0" then
        return
    end

    local v88 = IT("Sound", v79)

    v88.SoundId = v78
    v88.Volume = v80
    v88.Pitch = v81
    v88.Looped = v82
    v88.MaxDistance = v83
    v88.EmitterSize = v84
    v88.PlayOnRemove = v86

    if v87 == true and v85 == true and v82 == false then
        Debris:AddItem(v88, v88.TimeLength + 5)
    end

    if v85 == true then
        v88:Play()
    end

    return v88
end

function CreateWeldOrSnapOrMotor(p86, p87, p88, p89, p90, p91) -- line: 684
    local v89 = IT(p86)

    v89.Part0 = p88
    v89.Part1 = p89
    v89.C0 = p90
    v89.C1 = p91
    v89.Parent = p87

    return v89
end

local Sound = IT("Sound")

function CreateSound(p92, p93, p94, p95, p96) -- line: 695
    -- upvalues: Sound (copy)
    local clone

    coroutine.resume(coroutine.create(function() -- line: 697
        -- upvalues: p92 (copy), p93 (copy), p94 (copy), p95 (copy), p96 (copy), clone (ref), Sound (copy)
        clone = Sound:Clone()
        clone.Parent = p93
        clone.Volume = p94
        clone.Pitch = p95
        clone.SoundId = "http://www.roblox.com/asset/?id=" .. p92
        clone:play()

        if p96 == true then
            clone.Looped = true
        else
            repeat
                wait(1)
            until clone.Playing == false or clone.Parent ~= p93

            clone:remove()
        end
    end))

    return clone
end

function CFrameFromTopBack(p97, p98, p99) -- line: 714
    local v90 = p98:Cross(p99)

    return CF(p97.x, p97.y, p97.z, v90.x, p98.x, p99.x, v90.y, p98.y, p99.y, v90.z, p98.z, p99.z)
end

function WACKYEFFECT(p100) -- line: 720
    -- upvalues: v17 (copy)
    local v91 = p100.EffectType or "Sphere"
    local v92 = p100.Size or VT(1, 1, 1)
    local v93 = p100.Size2 or VT(0, 0, 0)
    local v94 = p100.Transparency or 0
    local v95 = p100.Transparency2 or 1
    local v96 = p100.CFrame or Torso.CFrame
    local v97 = p100.MoveToPos or nil
    local v98 = p100.RotationX or 0
    local v99 = p100.RotationY or 0
    local v100 = p100.RotationZ or 0
    local v101 = p100.Material or "Neon"
    local v102 = p100.Color or C3(1, 1, 1)
    local v103 = p100.Time or 45
    local v104 = p100.SoundID or nil
    local v105 = p100.SoundPitch or nil
    local v106 = p100.SoundVolume or nil

    coroutine.resume(coroutine.create(function() -- line: 737
        -- upvalues: v91 (copy), v94 (copy), v95 (copy), v97 (copy), v98 (copy), v99 (copy), v100 (copy), v101 (copy), v103 (copy), v104 (copy), v105 (copy), v106 (copy), v102 (copy), v92 (copy), v93 (copy), v96 (copy), v17 (copy)
        local v107 = CreatePart(3, v17, v101, 0, v94, BRICKC("Pearl"), "Effect", VT(1, 1, 1), true)
        local v108, v109

        if v104 == nil or v105 == nil or v106 == nil then
            v108 = false
        else
            v108 = true
            v109 = CreateSound(v104, v107, v106, v105, false)
        end

        v107.Color = v102

        local v110

        if v91 == "Sphere" then
            v110 = CreateMesh("SpecialMesh", v107, "Sphere", "", "", v92, VT(0, 0, 0))
        elseif v91 == "Block" then
            v110 = IT("BlockMesh", v107)
            v110.Scale = VT(v92.X, v92.X, v92.X)
        elseif v91 == "Wave" then
            v110 = CreateMesh("SpecialMesh", v107, "FileMesh", "20329976", "", v92, VT(0, 0, -v92.X / 8))
        elseif v91 == "Ring" then
            v110 = CreateMesh("SpecialMesh", v107, "FileMesh", "559831844", "", VT(v92.X, v92.X, 0.1), VT(0, 0, 0))
        elseif v91 == "Slash" then
            v110 = CreateMesh("SpecialMesh", v107, "FileMesh", "662586858", "", VT(v92.X / 10, 0, v92.X / 10), VT(0, 0, 0))
        elseif v91 == "Round Slash" then
            v110 = CreateMesh("SpecialMesh", v107, "FileMesh", "662585058", "", VT(v92.X / 10, 0, v92.X / 10), VT(0, 0, 0))
        elseif v91 == "Swirl" then
            v110 = CreateMesh("SpecialMesh", v107, "FileMesh", "1051557", "", v92, VT(0, 0, 0))
        elseif v91 == "Skull" then
            v110 = CreateMesh("SpecialMesh", v107, "FileMesh", "4770583", "", v92, VT(0, 0, 0))
        elseif v91 == "Crystal" then
            v110 = CreateMesh("SpecialMesh", v107, "FileMesh", "9756362", "", v92, VT(0, 0, 0))
        end

        if v110 ~= nil then
            local v111 = if v97 == nil then nil else (v96.p - v97).Magnitude / v103
            local v112 = v92 - v93
            local v113 = v94 - v95

            if v91 == "Block" then
                v107.CFrame = v96 * ANGLES(RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360)))
            else
                v107.CFrame = v96
            end

            for _ = 1, v103 + 1 do
                Swait()
                v110.Scale -= v112 / v103

                if v91 == "Wave" then
                    v110.Offset = VT(0, 0, -v110.Scale.X / 8)
                end

                v107.Transparency -= v113 / v103

                if v91 == "Block" then
                    v107.CFrame = v96 * ANGLES(RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360)))
                else
                    v107.CFrame *= ANGLES(RAD(v98), RAD(v99), RAD(v100))
                end

                if v97 ~= nil then
                    local Orientation = v107.Orientation

                    v107.CFrame = CF(v107.Position, v97) * CF(0, 0, -v111)
                    v107.Orientation = Orientation
                end
            end

            if v108 == false then
                v107:remove()
            else
                v109.Stopped:Connect(function() -- line: 800
                    -- upvalues: v107 (copy)
                    v107:remove()
                end)
            end
        else
            if v108 ~= false then
                repeat
                    Swait()
                until v109.Playing == false
            end

            v107:remove()
        end
    end))
end

function MakeForm(p101, p102) -- line: 815
    if p102 == "Cyl" then
        IT("CylinderMesh", p101)
    elseif p102 == "Ball" then
        IT("SpecialMesh", p101).MeshType = "Sphere"
    elseif p102 == "Wedge" then
        IT("SpecialMesh", p101).MeshType = "Wedge"
    end
end

function SpawnTrail(p103, p104, p105) -- line: 827
    -- upvalues: v17 (copy)
    local Trail = CreatePart(3, v17, "Neon", 0, 0.5, "Persimmon", "Trail", VT(0, 0, 0))

    MakeForm(Trail, "Cyl")

    local Magnitude = (p103 - p104).Magnitude

    if p105 == true then
        Trail.Size = VT(0.5, Magnitude, 0.5)
    else
        Trail.Size = VT(0.25, Magnitude, 0.25)
    end

    Trail.CFrame = CF(p103, p104) * CF(0, 0, -Magnitude / 2) * ANGLES(RAD(90), RAD(0), RAD(0))
    coroutine.resume(coroutine.create(function() -- line: 837
        -- upvalues: Trail (copy)
        for _ = 1, 10 do
            Swait()
            Trail.Transparency += 0.008
            Trail.Size += VT(0.08, 0, 0.08)
        end

        Trail:remove()
    end))
end

function MagicSphere(p106, p107, p108, p109, p110) -- line: 847
    -- upvalues: v17 (copy)
    local v114 = CreatePart(3, v17, "Neon", 0, 0, BRICKC(p109), "Effect", VT(1, 1, 1), true)
    local v115 = IT("SpecialMesh", v114)

    v115.MeshType = "Sphere"
    v115.Scale = p106
    v115.Offset = VT(0, 0, 0)
    v114.CFrame = p108
    coroutine.resume(coroutine.create(function(_) -- line: 854
        -- upvalues: p107 (copy), p110 (copy), v114 (copy), v115 (copy)
        for _ = 1, p107 do
            Swait()
            v115.Scale += p110
            v114.Transparency += 1 / p107

            if v114.Transparency > 0.99 then
                v114:remove()
            end
        end
    end))
end

function MagicSphereCo(p112, p113, p114, p115, p116) -- line: 866
    -- upvalues: v17 (copy)
    local v116 = CreatePart(3, v17, "Neon", 0, 0, BRICKC(p115), "Effect", VT(1, 1, 1), true)
    local v117 = IT("SpecialMesh", v116)

    v117.MeshType = "Sphere"
    v117.Scale = p112
    v117.Offset = VT(0, 0, 0)
    v116.CFrame = p114
    coroutine.resume(coroutine.create(function(_) -- line: 873
        -- upvalues: p113 (copy), p116 (copy), v116 (copy), v117 (copy)
        for _ = 1, p113 do
            Swait()
            v117.Scale += p116
            v116.Transparency += 1 / p113

            if v116.Transparency > 0.99 then
                v116:remove()
            end
        end
    end))
end

function MagicBlock(p118, p119, p120, p121, p122) -- line: 885
    -- upvalues: v17 (copy)
    local v118 = CreatePart(3, v17, "ForceField", 0, 0.5, BRICKC(p121), "Effect", VT(p118, p118, p118), true)
    local v119 = IT("BlockMesh", v118)

    v118.CFrame = p120 * ANGLES(RAD(math.random(-360, 360)), RAD(math.random(-360, 360)), RAD(math.random(-360, 360)))
    coroutine.resume(coroutine.create(function(_) -- line: 889
        -- upvalues: p119 (copy), p120 (copy), p122 (copy), v118 (copy), v119 (copy)
        for _ = 1, p119 do
            Swait()
            v119.Scale += p122
            v118.CFrame = p120 * ANGLES(RAD(math.random(-360, 360)), RAD(math.random(-360, 360)), RAD(math.random(-360, 360)))
            v118.Transparency += 0.5 / p119

            if v118.Transparency > 0.99 then
                v118:remove()
            end
        end
    end))
end

function CreateRing(p124, p125, p126, p127, p128, p129, p130) -- line: 902
    -- upvalues: v17 (copy)
    local Effect = CreatePart(3, v17, "Neon", 0, 0.5, BRICKC(p129), "Effect", VT(0, 0, 0))
    local v120 = CreateMesh("SpecialMesh", Effect, "FileMesh", "559831844", "", p124, VT(0, 0, 0))

    Effect.CFrame = p128
    coroutine.resume(coroutine.create(function(_) -- line: 906
        -- upvalues: p125 (copy), p126 (copy), p127 (copy), p130 (copy), Effect (copy), v120 (copy)
        for _ = 1, p127 do
            Swait()
            v120.Scale += p130

            if p125 == true then
                Effect.CFrame *= CFrame.fromEulerAnglesXYZ(0, p126, 0)
            end

            Effect.Transparency += 0.5 / p127

            if Effect.Transparency > 0.99 then
                Effect:remove()
            end
        end
    end))
end

local Decal = IT("Decal")

function MagicRing() -- line: 922
    -- upvalues: v17 (copy), Decal (copy)
    local v121 = CreatePart(3, v17, "Granite", 0, 1, "Maroon", "MagicRing", VT(0, 0, 0), true)
    local v122 = IT("BlockMesh", v121)
    local clone = Decal:Clone()

    clone.Parent = v121
    clone.Face = "Bottom"
    clone.Name = "BottomTexture"

    local clone2 = Decal:Clone()

    clone2.Parent = v121
    clone2.Face = "Top"
    clone2.Name = "TopTexture"
    clone.Texture = "http://www.roblox.com/asset/?id=1208118228"
    clone2.Texture = "http://www.roblox.com/asset/?id=1208118228"
    clone.Color3 = C3(0, 0, 0)
    clone2.Color3 = C3(1, 1, 1)

    return v121, v122, clone2, clone
end

Debris = game:GetService("Debris")

function CastProperRay(p132, p133, p134, p135) -- line: 942
    local lookVector = CF(p132, p133).lookVector

    return Raycast(p132, lookVector, p134, p135)
end

function turnto(p136) -- line: 947
    RootPart.CFrame = CFrame.new(RootPart.CFrame.p, VT(p136.X, RootPart.Position.Y, p136.Z)) * CFrame.new(0, 0, 0)
end

function SHAKECAM(p137, p138, p139, p140) -- line: 951
    local Descendants = workspace:GetDescendants()

    for _, v123 in pairs(Descendants) do
        if v123.ClassName == "Model" and v123:FindFirstChildOfClass("Humanoid") then
            local v124 = v123:FindFirstChild("Torso") or v123:FindFirstChild("UpperTorso")

            if v124 and (v124.Position - p137).Magnitude <= p138 then
                local clone = script.CamShake:Clone()

                clone.Shake.Value = p139
                clone.Timer.Value = p140
                clone.Parent = v123
                clone.Disabled = false
            end
        end
    end
end

function WWeld(p141, p142, p143) -- line: 977
    local Weld = Instance.new("Weld", p141)

    Weld.Part0 = p141
    Weld.Part1 = p142

    if p143 ~= nil then
        Weld.C0 = p143
    end
end

for _ = 1, 10 do
    wait()
end

Head.Transparency = 1
Torso.Transparency = 1
RightArm.Transparency = 1
LeftArm.Transparency = 1
LeftLeg.Transparency = 1
RightLeg.Transparency = 1

local clone = script.Weapon:Clone()

for _, descendant in pairs(clone:GetDescendants()) do
    if descendant:IsA("BasePart") then
        descendant.CanCollide = false
        descendant.Massless = false
    end
end

clone.Parent = RightArm
CreateWeld(clone.PrimaryPart, RightArm, clone.PrimaryPart, 0, -0, 0.9, 1.5707963267948966, 0, 0, 0, 0, 0, 0, 0, 0)

local Hole = clone.Hole
local v125 = IT("ParticleEmitter", nil)

v125.Enabled = false
v125.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.3),
    NumberSequenceKeypoint.new(0.3, 0),
    NumberSequenceKeypoint.new(1, 1)
})
v125.LightEmission = 0.5
v125.Rate = 150
v125.ZOffset = 0.2
v125.Rotation = NumberRange.new(-180, 180)
v125.RotSpeed = NumberRange.new(-180, 180)
v125.Texture = "http://www.roblox.com/asset/?id=304437537"
v125.Color = ColorSequence.new(C3(255, 255, 0), C3(255, 255, 0))

function ParticleEmitter(p144) -- line: 1029
    -- upvalues: v125 (copy)
    local clone = v125:Clone()
    local v126 = p144.Speed or 5
    local v127 = p144.Drag or 0
    local v128 = p144.Size1 or 1
    local v129 = p144.Size2 or 5
    local v130 = p144.Lifetime1 or 1
    local v131 = p144.Lifetime2 or 1.5
    local v132 = p144.Parent or Torso
    local v133 = p144.Emit or 100
    local v134 = p144.Offset or 360
    local v135 = p144.Acel or VT(0, 0, 0)
    local v136 = p144.Enabled or false

    clone.Parent = v132
    clone.Size = NumberSequence.new(v128, v129)
    clone.Lifetime = NumberRange.new(v130, v131)
    clone.Speed = NumberRange.new(v126)
    clone.VelocitySpread = v134
    clone.Drag = v127
    clone.Acceleration = v135

    if v136 == false then
        clone:Emit(v133)
        Debris:AddItem(clone, v131)
    else
        clone.Enabled = true
    end

    return clone
end

ParticleEmitter({
    Speed = 5,
    Drag = 0,
    Size1 = 1,
    Size2 = 5,
    Lifetime1 = 1,
    Lifetime2 = 1.5,
    Emit = 100,
    Offset = 360,
    Enabled = false,
    Parent = Torso
})

for _, child in pairs(Model2:GetChildren()) do
    if child.ClassName == "Part" then
        child.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
    end
end

Model2.Parent = Character
Model.Parent = Character
C3(1, 1, 1)

local t6 = {}
local y

for _, descendant in pairs(Character:GetDescendants()) do
    if not descendant:IsA("BasePart") or descendant.Name == "Handle" then
        if descendant:IsA("JointInstance") or descendant:IsA("Shirt") or descendant:IsA("Pants") then
            y = {
                descendant,
                descendant.Parent,
                nil,
                nil,
                nil,
                nil,
                nil
            }
            table.insert(t6, y)
        end
    else
        if descendant ~= RootPart and descendant ~= Torso and descendant ~= Head and descendant ~= RightArm and descendant ~= LeftArm and descendant ~= RightLeg and descendant ~= LeftLeg then
            descendant.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
        end

        y = {
            descendant,
            descendant.Parent,
            descendant.Material,
            descendant.Color,
            descendant.Transparency,
            descendant.Size,
            descendant.Name
        }
        table.insert(t6, y)
    end
end

function refit() -- line: 1102
    -- upvalues: v17 (copy), t6 (copy)
    Character.Parent = workspace
    v17.Parent = Character

    for i = 1, #t6 do
        if t6[i] ~= nil then
            local v137 = t6[i]
            local v138 = v137[1]
            local v139 = v137[2]
            local v140 = v137[3]
            local _ = v137[4]
            local v141 = v137[5]
            local v142 = v137[7]

            if v138.ClassName == "Part" and v138 ~= RootPart then
                v138.Material = v140
                v138.Transparency = v141
                v138.Name = v142
            end

            if v138.Parent ~= v139 then
                if v138.Name == "Head" or v138.Name == "Neck" or v138.Name == "Torso" then
                    Humanoid:remove()
                end

                v138.Parent = v139

                if v138.Name == "Head" or v138.Name == "Neck" or v138.Name == "Torso" then
                    Humanoid = IT("Humanoid", Character)
                end
            end
        end
    end
end

Humanoid.Died:connect(function() -- line: 1131
    refit()
end)

function chatfunc(p145) -- line: 1148
    coroutine.wrap(function() -- line: 1149
        -- upvalues: p145 (copy)
        if Character:FindFirstChild("TalkingBillBoard") ~= nil then
            Character:FindFirstChild("TalkingBillBoard"):destroy()
        end

        local BillboardGui = Instance.new("BillboardGui", Character)

        BillboardGui.Size = UDim2.new(0, 100, 0, 40)
        BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
        BillboardGui.Adornee = Character.Head
        BillboardGui.Name = "TalkingBillBoard"

        local TextLabel = Instance.new("TextLabel", BillboardGui)

        TextLabel.BackgroundTransparency = 1
        TextLabel.BorderSizePixel = 0
        TextLabel.Text = ""
        TextLabel.Font = "SourceSansItalic"
        TextLabel.TextSize = 40
        TextLabel.TextStrokeTransparency = 0
        TextLabel.Size = UDim2.new(1, 0, 0.5, 0)
        coroutine.resume(coroutine.create(function() -- line: 1166
            -- upvalues: TextLabel (copy)
            while TextLabel ~= nil do
                Swait()
                TextLabel.Position = UDim2.new(math.random(-0.4, 0.4), math.random(-5, 5), 0.05, math.random(-5, 5))
                TextLabel.Rotation = math.random(-5, 5)
                TextLabel.TextColor3 = Color3.new(0, 0, 0)
                TextLabel.TextStrokeColor3 = Color3.new(1, 1, 1)
            end
        end))

        for i = 1, string.len(p145) do
            Swait()
            TextLabel.Text = string.sub(p145, 1, i)
        end

        Swait(90)

        for i = 0, 1, 0.025 do
            Swait()
            BillboardGui.ExtentsOffset = Vector3.new(math.random(-i, i), math.random(-i, i), math.random(-i, i))
            TextLabel.TextStrokeTransparency = i
            TextLabel.TextTransparency = i
        end

        BillboardGui:Destroy()
    end)()
end

function onChatted(p146) -- line: 1191
    chatfunc(p146)
end

v2.Chatted:connect(onChatted)

function printbye(p147) -- line: 1197
    local t7 = {
        "You cannot struggle, ",
        "Your existance is an insult, ",
        "Fade, ",
        "Your existance is not desired, ",
        "You are not permitted here, ",
        "You are not to decide your fate, ",
        "Be gone, ",
        "You are already dead, ",
        "Your live is an anomaly, ",
        "Don't dare to return, ",
        "Why are you resisting, ",
        "You cannot exist here, ",
        "Why are you struggling, ",
        "Your fate was already decided, ",
        "Goodbye, ",
        "You cannot ignore my command, ",
        "You cannot resist my command, ",
        "You already died, "
    }

    chatfunc(t7[MRANDOM(1, #t7)] .. p147 .. ".")
end

workspace.ChildAdded:connect(function(p148) -- line: 1202
    -- upvalues: t2 (copy)
    for i = 1, #t2 do
        if t2[i] ~= nil and p148.Name == t2[i] then
            coroutine.resume(coroutine.create(function() -- line: 1206
                -- upvalues: p148 (copy)
                printbye(p148.Name)
                p148:ClearAllChildren()
                Debris:AddItem(p148, 5E-04)
            end))
        end
    end
end)

function Banish(p149) -- line: 1220
    -- upvalues: v17 (copy), t2 (copy)
    if p149 then
        coroutine.resume(coroutine.create(function() -- line: 1222
            -- upvalues: p149 (copy), v17 (copy), t2 (copy)
            table.insert(t2, p149.Name)
            printbye(p149.Name)
            p149.Archivable = true

            local clone = p149:Clone()

            p149:Destroy()
            clone.Parent = v17
            clone:BreakJoints()

            local t8 = {
                "Glass",
                "Neon"
            }

            for _, descendant in pairs(clone:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    if descendant.Name == "Torso" or descendant.Name == "UpperTorso" or descendant == clone.PrimaryPart then
                        CreateSound(340722848, descendant, 10, 1, false)
                    end

                    descendant.Anchored = true
                    descendant.Transparency += 0.2
                    descendant.Material = t8[MRANDOM(1, 2)]
                    descendant.Color = C3(1, 1, 1)

                    if descendant.ClassName == "MeshPart" then
                        descendant.TextureID = ""
                    end

                    if descendant:FindFirstChildOfClass("SpecialMesh") then
                        descendant:FindFirstChildOfClass("SpecialMesh").TextureId = ""
                    end

                    if descendant:FindFirstChildOfClass("Decal") then
                        descendant:FindFirstChildOfClass("Decal"):remove()
                    end

                    descendant.Name = "Banished"
                    descendant.CanCollide = false
                    continue
                end

                descendant:remove()
            end

            local v145 = false

            for _ = 1, 35 do
                if v145 == false then
                    v145 = true
                elseif v145 == true then
                    v145 = false
                end

                for _, descendant in pairs(clone:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = true
                        descendant.Material = t8[MRANDOM(1, 2)]
                        descendant.Transparency += 0.022857142857142857

                        if v145 == false or v145 == true then
                            descendant.CFrame *= CF(MRANDOM(-45, 45) / 45, MRANDOM(-45, 45) / 45, MRANDOM(-45, 45) / 45)
                        end
                    end
                end

                Swait()
            end

            clone:remove()
        end))
    end
end

function ApplyAoE(p150, p151, p152) -- line: 1283
    -- upvalues: v2 (copy)
    local Descendants = workspace:GetDescendants()

    for _, v146 in pairs(Descendants) do
        if v146.ClassName == "Model" and v146 ~= Character then
            local Humanoid = v146:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                local v147 = v146:FindFirstChild("Torso") or v146:FindFirstChild("UpperTorso")

                if v147 then
                    if (v147.Position - p150).Magnitude <= p151 then
                        if p152 == true then
                            Banish(v146)
                        elseif p152 == "Gravity" then
                            Humanoid.PlatformStand = true

                            if v147:FindFirstChild("V3BanishForce" .. v2.Name) then
                                local BodyPosition = Instance.new("BodyPosition", v147)

                                BodyPosition.D = 15
                                BodyPosition.P = 20000
                                BodyPosition.maxForce = Vector3.new(1e999, 1e999, 1e999)
                                BodyPosition.position = v147.Position
                                BodyPosition.Name = "V3BanishForce" .. v2.Name
                            else
                                v147:FindFirstChild("V3BanishForce" .. v2.Name).position = v147.Position + VT(0, 0.3, 0)
                                v147.RotVelocity = VT(MRANDOM(-25, 25), MRANDOM(-25, 25), MRANDOM(-25, 25))
                            end
                        else
                            Humanoid.PlatformStand = false
                        end
                    elseif p152 == "Gravity" and v147:FindFirstChild("V3BanishForce" .. v2.Name) then
                        v147:FindFirstChild("V3BanishForce" .. v2.Name):remove()
                        Humanoid.PlatformStand = false
                    end
                end
            end
        end
    end
end

function ManualDamage(p153, p154, _) -- line: 1325
    -- upvalues: v2 (copy)
    local BoolValue = Instance.new("BoolValue", p153.Parent)

    BoolValue.Name = "HitBy" .. v2.Name
    game:GetService("Debris"):AddItem(BoolValue, 0.001)

    local v148 = p154 * 1

    if p153.Health == 0 then
        return
    end

    MRANDOM(1, 100)

    local v149 = v148

    if p153.Health < v148 then
        v149 = math.ceil(p153.Health)

        if v149 == 0 then
            v149 = 0.1
        end
    end

    p153.Health -= v149
end

local _ParticleEmitter = Instance.new("ParticleEmitter")

_ParticleEmitter.Color = ColorSequence.new(Color3.new(0.5, 0, 0), Color3.new(0.3, 0, 0))
_ParticleEmitter.LightEmission = 0.1
_ParticleEmitter.Texture = "http://www.roblox.com/asset/?ID=291880914"
aaa = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.6),
    NumberSequenceKeypoint.new(1, 2)
})
bbb = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.0636, 0),
    NumberSequenceKeypoint.new(1, 1)
})
_ParticleEmitter.Transparency = bbb
_ParticleEmitter.Size = aaa
_ParticleEmitter.ZOffset = 0.9
_ParticleEmitter.Acceleration = Vector3.new(0, -15, 0)
_ParticleEmitter.LockedToPart = false
_ParticleEmitter.EmissionDirection = "Back"
_ParticleEmitter.Lifetime = NumberRange.new(1, 2)
_ParticleEmitter.Rotation = NumberRange.new(-100, 100)
_ParticleEmitter.RotSpeed = NumberRange.new(-100, 100)
_ParticleEmitter.Speed = NumberRange.new(10)
_ParticleEmitter.Enabled = false
_ParticleEmitter.VelocitySpread = 999

function getbloody(p156, _) -- line: 1361
    -- upvalues: v17 (copy)
    local v150 = CreatePart(3, v17, "Metal", 0, 1, "Mid gray", "Blood", p156.Size)

    v150.CFrame = p156.CFrame

    local t9 = {
        "2731462191"
    }

    Debris:AddItem(v150, 5)
    CreateSound(t9[MRANDOM(1, #t9)], v150, 1, 2)
    CreateSound(t9[MRANDOM(1, #t9)], v150, 1, 2)
    CreateSound(t9[MRANDOM(1, #t9)], v150, 1, 2)
end

function ManualAoE(p158, p159, p160, p161, p162, p163) -- line: 1371
    -- upvalues: v17 (copy)
    local Descendants = workspace:GetDescendants()

    for _, v151 in pairs(Descendants) do
        if v151.ClassName == "Model" and v151 ~= Character and v151.Parent ~= v17 then
            local Humanoid = v151:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                local v152 = v151:FindFirstChild("Torso") or v151:FindFirstChild("UpperTorso")

                if v152 and (v152.Position - p158).Magnitude <= p159 then
                    if p163 == true then
                        v151:BreakJoints()
                    else
                        local v153 = MRANDOM(p160, p161)

                        ManualDamage(Humanoid, v153, v152)
                    end

                    if p162 > 0 then
                        for _, child in pairs(v151:GetChildren()) do
                            if child:IsA("BasePart") then
                                local BodyVelocity = Instance.new("BodyVelocity")

                                BodyVelocity.maxForce = Vector3.new(1E+09, 1E+09, 1E+09)
                                BodyVelocity.velocity = CF(p158, v152.Position).lookVector * p162
                                BodyVelocity.Parent = child
                                Debris:AddItem(BodyVelocity, 0.05)
                            end
                        end
                    end
                end
            end
        end
    end
end

function Dismember(p164, p165) -- line: 1404
    for _, descendant in pairs(p164:GetDescendants()) do
        if descendant:IsA("Script") or descendant:IsA("LocalScript") then
            descendant:Destroy()
        end
    end

    if p165 == "Ragdoll" then
        local Humanoid = p164:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Humanoid.Health = 0
        end

        if p164:FindFirstChild("UpperTorso") then
            local clone = script.R15Ragdoll:Clone()

            clone.Parent = p164
            clone.Disabled = false
        else
            local clone = script.R6Ragdoll:Clone()

            clone.Parent = p164
            clone.Disabled = false
        end

        p164:BreakJoints()
    else
        local v154 = p164:FindFirstChild("Torso") or p164:FindFirstChild("UpperTorso")
        local Head = p164:FindFirstChild("Head")

        if v154 and Head then
            if p165 == "Head" then
                if v154:FindFirstChild("TorsoA4") then
                    v154:FindFirstChild("TorsoA4"):Remove()
                elseif p164:FindFirstChild("RagdollConstraintHead") then
                    p164:FindFirstChild("RagdollConstraintHead"):Remove()
                end

                Head:BreakJoints()
            elseif p165 == "RightArm" then
                if v154:FindFirstChild("TorsoA3") then
                    v154:FindFirstChild("TorsoA3"):Remove()
                elseif p164:FindFirstChild("RagdollConstraintRightUpperArm") then
                    p164:FindFirstChild("RagdollConstraintRightUpperArm"):Remove()
                end
            elseif p165 == "LeftArm" then
                if v154:FindFirstChild("TorsoA2") then
                    v154:FindFirstChild("TorsoA2")
                elseif p164:FindFirstChild("RagdollConstraintLeftUpperArm") then
                    p164:FindFirstChild("RagdollConstraintLeftUpperArm"):Remove()
                end
            elseif p165 == "Legs" then
                if v154.Name == "Torso" then
                    if v154:FindFirstChild("TorsoA") then
                        v154:FindFirstChild("TorsoA"):Remove()
                    end

                    if v154:FindFirstChild("TorsoA1") then
                        v154:FindFirstChild("TorsoA1"):Remove()
                    end
                elseif p164:FindFirstChild("RagdollConstraintUpperTorso") then
                    p164:FindFirstChild("RagdollConstraintUpperTorso"):Remove()
                end
            end
        end
    end
end

function AttachmentCFrame(p166) -- line: 1464
    return p166.Parent.CFrame * CF(p166.Position)
end

function R15Ragdoll(p167, p168) -- line: 1468
    p167:BreakJoints()
    coroutine.resume(coroutine.create(function() -- line: 1470
        -- upvalues: p167 (copy), p168 (copy)
        recurse(p167, function(_, p170) -- line: 1471
            if not p170:IsA("Attachment") then
                return
            end

            p170.Axis = Vector3.new(0, 1, 0)
            p170.SecondaryAxis = Vector3.new(0, 0, 1)
            p170.Rotation = Vector3.new(0, 0, 0)
        end)

        for _, v155 in next, p167:GetChildren() do
            if v155:IsA("Accoutrement") then
                for _, v156 in next, v155:GetChildren() do
                    if not v156:IsA("BasePart") or v156.Name == "HumanoidRootPart" then
                        if v156.Name == "HumanoidRootPart" then
                            v156:remove()
                        end
                    else
                        local Attachment = v156:FindFirstChildOfClass("Attachment")
                        local v157 = getAttachment0(p167, Attachment.Name)

                        if v157 and Attachment then
                            local HingeConstraint = Instance.new("HingeConstraint")

                            HingeConstraint.Attachment0 = v157
                            HingeConstraint.Attachment1 = Attachment
                            HingeConstraint.LimitsEnabled = true
                            HingeConstraint.UpperAngle = 0
                            HingeConstraint.LowerAngle = 0
                            HingeConstraint.Parent = p167
                        end

                        ArtificialHitbox(v156)
                    end
                end
            end
        end

        ragdollJoint(p167, p167.LowerTorso, p167.UpperTorso, "Waist", "BallSocket", {
            { "LimitsEnabled", true },
            { "UpperAngle", 5 }
        })

        if p167:FindFirstChild("Head") then
            ragdollJoint(p167, p167.UpperTorso, p167.Head, "Neck", "BallSocket", {
                { "LimitsEnabled", true },
                { "UpperAngle", 15 }
            })
        end

        local t10 = {
            { "LimitsEnabled", true },
            { "UpperAngle", 0 },
            { "LowerAngle", 0 }
        }

        ragdollJoint(p167, p167.LeftLowerArm, p167.LeftHand, "LeftWrist", "Hinge", t10)
        ragdollJoint(p167, p167.RightLowerArm, p167.RightHand, "RightWrist", "Hinge", t10)

        local t11 = {
            { "LimitsEnabled", true },
            { "UpperAngle", 0 },
            { "LowerAngle", -75 }
        }

        ragdollJoint(p167, p167.LeftUpperLeg, p167.LeftLowerLeg, "LeftKnee", "Hinge", t11)
        ragdollJoint(p167, p167.RightUpperLeg, p167.RightLowerLeg, "RightKnee", "Hinge", t11)

        local t12 = {
            { "LimitsEnabled", true },
            { "UpperAngle", 15 },
            { "LowerAngle", -45 }
        }

        ragdollJoint(p167, p167.LeftLowerLeg, p167.LeftFoot, "LeftAnkle", "Hinge", t12)
        ragdollJoint(p167, p167.RightLowerLeg, p167.RightFoot, "RightAnkle", "Hinge", t12)

        if p168 == true then
            ragdollJoint(p167, p167.UpperTorso, p167.RightUpperArm, "RightShoulder", "BallSocket")
            ragdollJoint(p167, p167.RightUpperArm, p167.RightLowerArm, "RightElbow", "BallSocket")
            ragdollJoint(p167, p167.UpperTorso, p167.LeftUpperArm, "LeftShoulder", "BallSocket")
            ragdollJoint(p167, p167.LeftUpperArm, p167.LeftLowerArm, "LeftElbow", "BallSocket")
        end

        ragdollJoint(p167, p167.LowerTorso, p167.LeftUpperLeg, "LeftHip", "BallSocket")
        ragdollJoint(p167, p167.LowerTorso, p167.RightUpperLeg, "RightHip", "BallSocket")
        Debris:AddItem(p167, 5)
    end))
end

function Ragdoll(p171, p172, p173) -- line: 1547
    coroutine.resume(coroutine.create(function() -- line: 1548
        -- upvalues: p171 (copy), p172 (copy), p173 (copy)
        p171:BreakJoints()
        p171:findFirstChild("Humanoid"):remove();
        (function()
            local Scan

            function Scan(p174) -- line: 1552
                -- upvalues: Scan (ref)
                for i = 1, #p174 do
                    Scan(p174[i]:GetChildren())

                    if p174[i].ClassName == "Weld" or p174[i].ClassName == "Motor6D" then
                        p174[i]:remove()
                    end
                end
            end

            return Scan
        end)()

        local Humanoid = IT("Humanoid")

        Humanoid.Name = "Corpse"
        Humanoid.Health = 0
        Humanoid.MaxHealth = 0
        Humanoid.PlatformStand = true
        Humanoid.Parent = p171
        Humanoid.DisplayDistanceType = "None"

        local Children = p171:GetChildren()

        for i = 1, #Children do
            if Children[i].Name == "THandle1" or Children[i].Name == "THandle2" then
                Children[i]:remove()
            end
        end

        local Torso = p171.Torso

        Vector3.new()

        if Torso then
            local _ = CFrame.new(p172.Position, Torso.Position).lookVector
            local Head = p171:FindFirstChild("Head")

            if Head then
                local Weld = Instance.new("Weld")

                Weld.Name = "Neck"
                Weld.Part0 = Torso
                Weld.Part1 = Head
                Weld.C0 = CFrame.new(0, 1.5, 0)
                Weld.C1 = CFrame.new()
                Weld.Parent = Torso
            end

            local v158 = p171:FindFirstChild("Right Arm")

            if v158 and p173 == true then
                v158.CFrame = Torso.CFrame * CFrame.new(1.5, 0, 0)

                local Glue = Instance.new("Glue")

                Glue.Name = "RightShoulder"
                Glue.Part0 = Torso
                Glue.Part1 = v158
                Glue.C0 = CFrame.new(1.5, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, -0, -0)
                Glue.C1 = CFrame.new(-0, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, -0, -0)
                Glue.Parent = Torso

                local Part = Instance.new("Part")

                Part.TopSurface = 0
                Part.BottomSurface = 0
                Part.formFactor = "Symmetric"
                Part.Size = Vector3.new(1, 1, 1)
                Part.Transparency = 1
                Part.CFrame = v158.CFrame * CFrame.new(0, -0.5, 0)
                Part.Parent = p171

                local Weld = Instance.new("Weld")

                Weld.Part0 = v158
                Weld.Part1 = Part
                Weld.C0 = CFrame.new(0, -0.5, 0)
                Weld.Parent = v158
            end

            local v159 = p171:FindFirstChild("Left Arm")

            if v159 and p173 == true then
                v159.CFrame = Torso.CFrame * CFrame.new(-1.5, 0, 0)

                local Glue = Instance.new("Glue")

                Glue.Name = "LeftShoulder"
                Glue.Part0 = Torso
                Glue.Part1 = v159
                Glue.C0 = CFrame.new(-1.5, 0.5, 0, -0, -0, -1, 0, 1, 0, 1, 0, 0)
                Glue.C1 = CFrame.new(0, 0.5, 0, -0, -0, -1, 0, 1, 0, 1, 0, 0)
                Glue.Parent = Torso

                local Part = Instance.new("Part")

                Part.TopSurface = 0
                Part.BottomSurface = 0
                Part.formFactor = "Symmetric"
                Part.Size = Vector3.new(1, 1, 1)
                Part.Transparency = 1
                Part.CFrame = v159.CFrame * CFrame.new(0, -0.5, 0)
                Part.Parent = p171

                local Weld = Instance.new("Weld")

                Weld.Part0 = v159
                Weld.Part1 = Part
                Weld.C0 = CFrame.new(0, -0.5, 0)
                Weld.Parent = v159
            end

            local v160 = p171:FindFirstChild("Right Leg")

            if v160 then
                v160.CFrame = Torso.CFrame * CFrame.new(0.5, -2, 0)

                local Glue = Instance.new("Glue")

                Glue.Name = "RightHip"
                Glue.Part0 = Torso
                Glue.Part1 = v160
                Glue.C0 = CFrame.new(0.5, -1, 0, 0, 0, 1, 0, 1, 0, -1, -0, -0)
                Glue.C1 = CFrame.new(0, 1, 0, 0, 0, 1, 0, 1, 0, -1, -0, -0)
                Glue.Parent = Torso

                local Part = Instance.new("Part")

                Part.TopSurface = 0
                Part.BottomSurface = 0
                Part.formFactor = "Symmetric"
                Part.Size = Vector3.new(1, 1, 1)
                Part.Transparency = 1
                Part.CFrame = v160.CFrame * CFrame.new(0, -0.5, 0)
                Part.Parent = p171

                local Weld = Instance.new("Weld")

                Weld.Part0 = v160
                Weld.Part1 = Part
                Weld.C0 = CFrame.new(0, -0.5, 0)
                Weld.Parent = v160
            end

            local v161 = p171:FindFirstChild("Left Leg")

            if v161 then
                v161.CFrame = Torso.CFrame * CFrame.new(-0.5, -2, 0)

                local Glue = Instance.new("Glue")

                Glue.Name = "LeftHip"
                Glue.Part0 = Torso
                Glue.Part1 = v161
                Glue.C0 = CFrame.new(-0.5, -1, 0, -0, -0, -1, 0, 1, 0, 1, 0, 0)
                Glue.C1 = CFrame.new(-0, 1, 0, -0, -0, -1, 0, 1, 0, 1, 0, 0)
                Glue.Parent = Torso

                local Part = Instance.new("Part")

                Part.TopSurface = 0
                Part.BottomSurface = 0
                Part.formFactor = "Symmetric"
                Part.Size = Vector3.new(1, 1, 1)
                Part.Transparency = 1
                Part.CFrame = v161.CFrame * CFrame.new(0, -0.5, 0)
                Part.Parent = p171

                local Weld = Instance.new("Weld")

                Weld.Part0 = v161
                Weld.Part1 = Part
                Weld.C0 = CFrame.new(0, -0.5, 0)
                Weld.Parent = v161
            end

            local Part = Instance.new("Part")

            Part.TopSurface = 0
            Part.BottomSurface = 0
            Part.formFactor = "Symmetric"
            Part.Size = Vector3.new(1, 1, 1)
            Part.Transparency = 1
            Part.CFrame = Torso.CFrame * CFrame.new(0, 0.5, 0)
            Part.Parent = p171

            local Weld = Instance.new("Weld")

            Weld.Part0 = Torso
            Weld.Part1 = Part
            Weld.C0 = CFrame.new(0, 0.5, 0)
            Weld.Parent = Torso
        end

        p171.Parent = workspace
        Debris:AddItem(p171, 5)

        return p171, Torso
    end))
end

function KickThatNigga(p175) -- line: 1724
    -- upvalues: v17 (copy)
    g = game.Players:GetPlayers()

    local v162 = IT("Folder", v17)
    local BillboardGui = Instance.new("BillboardGui", v162)

    BillboardGui.AlwaysOnTop = false
    BillboardGui.Size = UDim2.new(5, 35, 2, 35)
    BillboardGui.StudsOffset = Vector3.new(0, 1, 0)
    BillboardGui.Name = "Mark"

    local TextLabel = Instance.new("TextLabel", BillboardGui)

    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.BorderSizePixel = 0
    TextLabel.Text = ""
    TextLabel.Font = "SciFi"
    TextLabel.TextSize = 30
    TextLabel.TextStrokeTransparency = 1
    TextLabel.TextColor3 = Color3.new(1, 0, 0)
    TextLabel.TextStrokeColor3 = Color3.new(1, 0, 0)
    TextLabel.Size = UDim2.new(1, 0, 0.5, 0)
    TextLabel.Parent = BillboardGui
    CreateSound("527749592", p175, 600, 1, false)

    for _, child in ipairs(p175:GetChildren()) do
        if (child.ClassName == "Part" or child.ClassName == "MeshPart") and child.Name ~= "HumanoidRootPart" then
            local clone = child:Clone()

            clone.CanCollide = false
            clone.Anchored = true
            clone.CFrame = child.CFrame
            clone.Parent = v162
            clone.Material = "Granite"
            clone.Color = C3(0.3, 0, 0)

            if clone:FindFirstChildOfClass("Decal") then
                clone:FindFirstChildOfClass("Decal"):remove()
            end

            if clone.Name == "Head" then
                BillboardGui.Adornee = clone
            end

            if clone.ClassName == "MeshPart" then
                clone.TextureID = ""
            end
        end
    end

    for _, v163 in pairs(g) do
        v163:remove()
    end

    if p175 ~= Character then
        p175:remove()
    end

    if p175.Name == "Helkern" then
        Character:BreakJoints()
    end

    coroutine.resume(coroutine.create(function() -- line: 1776
        -- upvalues: v162 (copy), BillboardGui (copy)
        for _ = 1, 50 do
            Swait()

            for _, child in ipairs(v162:GetChildren()) do
                if child.ClassName == "Part" or child.ClassName == "MeshPart" then
                    child.Transparency = 1
                end

                BillboardGui.Enabled = false
            end

            Swait()

            for _, child in ipairs(v162:GetChildren()) do
                if child.ClassName == "Part" or child.ClassName == "MeshPart" then
                    child.Transparency = 0
                end

                BillboardGui.Enabled = true
            end
        end

        v162:remove()
    end))
end

function ApplyAoE(p176, p177, p178) -- line: 1797
    -- upvalues: v2 (copy)
    local Descendants = workspace:GetDescendants()

    for _, v164 in pairs(Descendants) do
        if v164.ClassName == "Model" and v164 ~= Character then
            local Humanoid = v164:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                local v165 = v164:FindFirstChild("Torso") or v164:FindFirstChild("UpperTorso")

                if v165 then
                    if (v165.Position - p176).Magnitude <= p177 then
                        if p178 == true then
                            KickThatNigga(v164)
                        elseif p178 == "Gravity" then
                            Humanoid.PlatformStand = true

                            if v165:FindFirstChild("V3BanishForce" .. v2.Name) then
                                local BodyPosition = Instance.new("BodyPosition", v165)

                                BodyPosition.D = 15
                                BodyPosition.P = 20000
                                BodyPosition.maxForce = Vector3.new(1e999, 1e999, 1e999)
                                BodyPosition.position = v165.Position
                                BodyPosition.Name = "V3BanishForce" .. v2.Name
                            else
                                v165:FindFirstChild("V3BanishForce" .. v2.Name).position = v165.Position + VT(0, 0.3, 0)
                                v165.RotVelocity = VT(MRANDOM(-25, 25), MRANDOM(-25, 25), MRANDOM(-25, 25))
                            end
                        else
                            Humanoid.PlatformStand = false
                        end
                    elseif p178 == "Gravity" and v165:FindFirstChild("V3BanishForce" .. v2.Name) then
                        v165:FindFirstChild("V3BanishForce" .. v2.Name):remove()
                        Humanoid.PlatformStand = false
                    end
                end
            end
        end
    end
end

local t13 = {}

function Ban(p179) -- line: 1840
    -- upvalues: v17 (copy), t13 (copy)
    if not p179 then
        return
    end

    g = game.Players:GetPlayers()

    local v166 = IT("Folder", v17)
    local BillboardGui = Instance.new("BillboardGui", v166)

    BillboardGui.AlwaysOnTop = false
    BillboardGui.Size = UDim2.new(5, 35, 2, 35)
    BillboardGui.StudsOffset = Vector3.new(0, 1, 0)
    BillboardGui.Name = "Mark"

    local TextLabel = Instance.new("TextLabel", BillboardGui)

    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.BorderSizePixel = 0
    TextLabel.Text = ""
    TextLabel.Font = "SciFi"
    TextLabel.TextSize = 30
    TextLabel.TextStrokeTransparency = 0
    TextLabel.TextColor3 = Color3.new(1, 0, 0)
    TextLabel.TextStrokeColor3 = Color3.new(1, 0, 0)
    TextLabel.Size = UDim2.new(1, 0, 0.5, 0)
    TextLabel.Parent = BillboardGui

    local Players = game:GetService("Players")
    local v167 = Players:FindFirstChild(p179.Name)

    if Players:FindFirstChild(p179.Name) then
        v167:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p179.Name) then
        v167:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p179.Name) then
        v167:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p179.Name) then
        v167:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p179.Name) then
        v167:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p179.Name) then
        v167:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild("Drago_TH") then
    end

    table.insert(t13, p179.name)
    coroutine.resume(coroutine.create(function() -- line: 1907
        -- upvalues: v166 (copy), BillboardGui (copy)
        for _ = 1, 50 do
            Swait()

            for _, child in ipairs(v166:GetChildren()) do
                if child.ClassName == "Part" or child.ClassName == "MeshPart" then
                    child.Transparency = 1
                end

                BillboardGui.Enabled = false
            end

            Swait()

            for _, child in ipairs(v166:GetChildren()) do
                if child.ClassName == "Part" or child.ClassName == "MeshPart" then
                    child.Transparency = 0
                end

                BillboardGui.Enabled = true
            end
        end

        v166:remove()
    end))
end

local function CheckForBan(p180) -- line: 1931
    -- upvalues: t13 (copy)
    for i = 1, #t13 do
        if p180.Name == t13[i] then
            p180:Kick("I ate your dignity")
        end
    end
end

game.Players.PlayerAdded:connect(function() -- line: 1940
    -- upvalues: CheckForBan (copy)
    for _, player in pairs(game.Players:GetPlayers()) do
        CheckForBan(player)
    end
end)

function Kick(p181) -- line: 1947
    -- upvalues: v17 (copy)
    g = game.Players:GetPlayers()

    local v168 = IT("Folder", v17)
    local BillboardGui = Instance.new("BillboardGui", v168)

    BillboardGui.AlwaysOnTop = false
    BillboardGui.Size = UDim2.new(5, 35, 2, 35)
    BillboardGui.StudsOffset = Vector3.new(0, 1, 0)
    BillboardGui.Name = "Mark"

    local TextLabel = Instance.new("TextLabel", BillboardGui)

    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.BorderSizePixel = 0
    TextLabel.Text = ""
    TextLabel.Font = "SciFi"
    TextLabel.TextSize = 30
    TextLabel.TextStrokeTransparency = 0
    TextLabel.TextColor3 = Color3.new(1, 0, 0)
    TextLabel.TextStrokeColor3 = Color3.new(1, 0, 0)
    TextLabel.Size = UDim2.new(1, 0, 0.5, 0)
    TextLabel.Parent = BillboardGui

    local Players = game:GetService("Players")
    local v169 = Players:FindFirstChild(p181.Name)

    if Players:FindFirstChild(p181.Name) then
        v169:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p181.Name) then
        v169:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p181.Name) then
        v169:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p181.Name) then
        v169:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p181.Name) then
        v169:Kick("Ur damn skids kid")
    end

    if Players:FindFirstChild(p181.Name) then
        v169:Kick("Ur damn skids kid")
    end

    coroutine.resume(coroutine.create(function() -- line: 2015
        -- upvalues: v168 (copy), BillboardGui (copy)
        for _ = 1, 50 do
            Swait()

            for _, child in ipairs(v168:GetChildren()) do
                if child.ClassName == "Part" or child.ClassName == "MeshPart" then
                    child.Transparency = 1
                end

                BillboardGui.Enabled = false
            end

            Swait()

            for _, child in ipairs(v168:GetChildren()) do
                if child.ClassName == "Part" or child.ClassName == "MeshPart" then
                    child.Transparency = 0
                end

                BillboardGui.Enabled = true
            end
        end

        v168:remove()
    end))
end

function ApplyAoE(p182, p183, p184) -- line: 2039
    -- upvalues: v2 (copy)
    local Descendants = workspace:GetDescendants()

    for _, v170 in pairs(Descendants) do
        if v170.ClassName == "Model" and v170 ~= Character then
            local Humanoid = v170:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                local v171 = v170:FindFirstChild("Torso") or v170:FindFirstChild("UpperTorso")

                if v171 then
                    if (v171.Position - p182).Magnitude <= p183 then
                        if p184 == true then
                            Banish(v170)
                        elseif p184 == "Gravity" then
                            Humanoid.PlatformStand = true

                            if v171:FindFirstChild("V3BanishForce" .. v2.Name) then
                                local BodyPosition = Instance.new("BodyPosition", v171)

                                BodyPosition.D = 15
                                BodyPosition.P = 20000
                                BodyPosition.maxForce = Vector3.new(1e999, 1e999, 1e999)
                                BodyPosition.position = v171.Position
                                BodyPosition.Name = "V3BanishForce" .. v2.Name
                            else
                                v171:FindFirstChild("V3BanishForce" .. v2.Name).position = v171.Position + VT(0, 0.3, 0)
                                v171.RotVelocity = VT(MRANDOM(-25, 25), MRANDOM(-25, 25), MRANDOM(-25, 25))
                            end
                        else
                            Humanoid.PlatformStand = false
                        end
                    elseif p184 == "Gravity" and v171:FindFirstChild("V3BanishForce" .. v2.Name) then
                        v171:FindFirstChild("V3BanishForce" .. v2.Name):remove()
                        Humanoid.PlatformStand = false
                    end
                end
            end
        end
    end
end

function KickAoE(p185, p186, p187) -- line: 2080
    local Descendants = workspace:GetDescendants()

    for _, v172 in pairs(Descendants) do
        if v172.ClassName == "Model" and v172 ~= Character and v172:FindFirstChildOfClass("Humanoid") then
            local v173 = v172:FindFirstChild("Torso") or v172:FindFirstChild("UpperTorso")

            if v173 and (v173.Position - p185).Magnitude <= p186 then
                if p187 == true then
                    Ban(v172)
                else
                    v172:BreakJoints()
                end
            end
        end
    end
end

local _ParticleEmitter2 = Instance.new("ParticleEmitter", art)

_ParticleEmitter2.LightEmission = 0.8
_ParticleEmitter2.Color = ColorSequence.new(BRICKC("New Yeller").Color)
_ParticleEmitter2.Lifetime = NumberRange.new(0.35, 1.5)
_ParticleEmitter2.Rotation = NumberRange.new(0, 360)
_ParticleEmitter2.Rate = 999
_ParticleEmitter2.VelocitySpread = 10000
_ParticleEmitter2.Acceleration = Vector3.new(0, 0, 0)
_ParticleEmitter2.Drag = 5
_ParticleEmitter2.Speed = NumberRange.new(0, 0, 0)
_ParticleEmitter2.Texture = "http://www.roblox.com/asset/?id=833874434"
_ParticleEmitter2.ZOffset = -1.5
_ParticleEmitter2.Name = "PE"
_ParticleEmitter2.Enabled = false

function particles(p188) -- line: 2124
    -- upvalues: _ParticleEmitter2 (copy)
    _ParticleEmitter2:Clone().Parent = p188
end

function KillChildren(p189) -- line: 2129
    -- upvalues: v17 (copy)
    p189:BreakJoints()

    for _, child in pairs(p189:GetChildren()) do
        if (child.ClassName == "Part" or child.ClassName == "MesPart") and child.Transparency < 1 then
            if child:FindFirstChildOfClass("Decal") then
                child:FindFirstChildOfClass("Decal"):remove()
            end

            particles(child)
            child.PE.Enabled = true
            child.Parent = v17
            child.CanCollide = false
            child.Material = "Neon"
            child.Color = C3(1, 0, 0)
            child.Transparency = 0

            local BodyPosition = Instance.new("BodyPosition", child)

            BodyPosition.P = 20000
            BodyPosition.maxForce = Vector3.new(1e999, 1e999, 1e999)
            BodyPosition.position = child.Position + VT(MRANDOM(-0.1, 0.1), MRANDOM(-0.1, 0.1), MRANDOM(-0.1, 0.1))
            BodyPosition.Name = "GravityForce"
            coroutine.resume(coroutine.create(function() -- line: 2149
                -- upvalues: child (copy)
                for _ = 1, 50 do
                    Swait()
                    child.Transparency += 0.01
                end

                child.PE.Enabled = false
                Debris:AddItem(child, 2)
            end))
        end
    end
end

function killnearest(p190, p191) -- line: 2162
    for _, child in ipairs(workspace:GetChildren()) do
        local Children = child:GetChildren()

        for i = 1, #Children do
            if (Children[i].ClassName == "Part" or Children[i].ClassName == "MeshPart") and child ~= Character and (Children[i].Position - p190).Magnitude < p191 and child.ClassName == "Model" then
                KillChildren(child)
            end
        end
    end
end

function Dismember(p192, p193) -- line: 2177
    for _, descendant in pairs(p192:GetDescendants()) do
        if descendant:IsA("Script") or descendant:IsA("LocalScript") then
            descendant:Destroy()
        end
    end

    if p193 == "Ragdoll" then
        local Humanoid = p192:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Humanoid.Health = 0
        end

        if p192:FindFirstChild("UpperTorso") then
            local clone = script.R15Ragdoll:Clone()

            clone.Parent = p192
            clone.Disabled = false
        else
            local clone = script.R6Ragdoll:Clone()

            clone.Parent = p192
            clone.Disabled = false
        end

        p192:BreakJoints()
    else
        local v174 = p192:FindFirstChild("Torso") or p192:FindFirstChild("UpperTorso")
        local Head = p192:FindFirstChild("Head")

        if v174 and Head then
            if p193 == "Head" then
                if v174:FindFirstChild("TorsoA4") then
                    v174:FindFirstChild("TorsoA4"):Remove()
                elseif p192:FindFirstChild("RagdollConstraintHead") then
                    p192:FindFirstChild("RagdollConstraintHead"):Remove()
                end

                Head:BreakJoints()
            elseif p193 == "RightArm" then
                if v174:FindFirstChild("TorsoA3") then
                    v174:FindFirstChild("TorsoA3"):Remove()
                elseif p192:FindFirstChild("RagdollConstraintRightUpperArm") then
                    p192:FindFirstChild("RagdollConstraintRightUpperArm"):Remove()
                end
            elseif p193 == "LeftArm" then
                if v174:FindFirstChild("TorsoA2") then
                    v174:FindFirstChild("TorsoA2")
                elseif p192:FindFirstChild("RagdollConstraintLeftUpperArm") then
                    p192:FindFirstChild("RagdollConstraintLeftUpperArm"):Remove()
                end
            elseif p193 == "Legs" then
                if v174.Name == "Torso" then
                    if v174:FindFirstChild("TorsoA") then
                        v174:FindFirstChild("TorsoA"):Remove()
                    end

                    if v174:FindFirstChild("TorsoA1") then
                        v174:FindFirstChild("TorsoA1"):Remove()
                    end
                elseif p192:FindFirstChild("RagdollConstraintUpperTorso") then
                    p192:FindFirstChild("RagdollConstraintUpperTorso"):Remove()
                end
            end
        end
    end
end

function ManSlaughter(p194) -- line: 2237
    if not p194 then
        return
    end

    local HumanoidRootPart = p194:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        HumanoidRootPart:Remove()
    end

    local Humanoid = p194:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.BreakJointsOnDeath = false
        Humanoid.Health = 0
    end

    if p194:FindFirstChild("R6Ragdoll") == nil and p194:FindFirstChild("R15Ragdoll") == nil then
        if p194:FindFirstChild("UpperTorso") then
            local clone = script.R15Ragdoll:Clone()

            clone.Parent = p194
            clone.Disabled = false
        else
            local clone = script.R6Ragdoll:Clone()

            clone.Parent = p194
            clone.Disabled = false
        end

        local v175 = p194:FindFirstChild("Torso") or p194:FindFirstChild("UpperTorso")

        if v175 then
            NewSound({
                ID = 146594648,
                VOLUME = 1,
                LOOP = false,
                MAXDISTANCE = 75,
                EMITTERSIZE = 15,
                PLAYING = true,
                PLAYONREMOVE = false,
                DOESDEBRIS = true,
                PARENT = v175,
                PITCH = MRANDOM(8, 12) / 10
            })
        end
    end

    p194:BreakJoints()

    if p194:FindFirstChild("Slaughtered") ~= nil then
        if p194:FindFirstChild("Slaughtered") then
            local v176 = p194:FindFirstChild("Torso") or p194:FindFirstChild("UpperTorso")

            if v176 then
                v176.RotVelocity = VT(0, MRANDOM(-25, 25), 0)
            end
        end
    else
        IT("Folder", p194).Name = "Slaughtered"
    end
end

function ApplyDamage2(p195, p196, p197) -- line: 2278
    -- upvalues: DamageRemote (copy)
    local v177 = p196 * 1
    local v178

    if not (p195.Health < 2000) or p197 ~= false then
        v178 = true
        DamageRemote:FireServer("BJoints", p195.Parent)
    elseif p195.Health - v177 > 0 then
        v178 = false
        DamageRemote:FireServer("Damage", p195)
    else
        v178 = true
        DamageRemote:FireServer("BJoints", p195.Parent)
    end

    if v178 ~= true then
        return
    end

    local t14 = {}

    for _, child in pairs(p195.Parent:GetChildren()) do
        if child:IsA("BasePart") then
            table.insert(t14, child)
        end
    end

    coroutine.resume(coroutine.create(function() -- line: 2299
        -- upvalues: t14 (copy), DamageRemote (copy)
        repeat
            Swait()

            local v179

            if MRANDOM(1, 5) == 1 then
                for i = 1, #t14 do
                    if MRANDOM(1, 5) == 1 then
                        v179 = t14[i]
                        table.remove(t14, i)
                        break
                    end
                end
            end

            if v179 ~= nil then
                local t15 = {
                    VT(6, 6, 6),
                    VT(10, 10, 10),
                    VT(20, 20, 20)
                }

                if v179.Name == "Head" then
                    getbloody(v179, 3)
                    WACKYEFFECT({
                        Time = 65,
                        EffectType = "Round Slash",
                        Transparency2 = 1,
                        Material = "Neon",
                        SoundID = 0,
                        SoundVolume = 2,
                        Size = VT(0.3, 0, 0.3),
                        Size2 = VT(0.4, 0, 0.4),
                        Transparency = v179.Transparency,
                        CFrame = v179.CFrame,
                        MoveToPos = v179.Position + VT(0, MRANDOM(5, 8) / 1.5, 0),
                        RotationX = MRANDOM(-25, 25) / 10,
                        RotationY = MRANDOM(-25, 25) / 10,
                        RotationZ = MRANDOM(-25, 25) / 10,
                        Color = C3(1, 0, 0),
                        SoundPitch = MRANDOM(12, 16) / 10
                    })
                    WACKYEFFECT({
                        Time = 45,
                        EffectType = "Sphere",
                        Transparency = 0.5,
                        Transparency2 = 1,
                        Material = "Neon",
                        SoundID = 0,
                        SoundVolume = 2,
                        Size = VT(4, 4, 4),
                        Size2 = t15[MRANDOM(1, #t15)],
                        CFrame = v179.CFrame,
                        MoveToPos = v179.Position + VT(0, MRANDOM(5, 8) / 1.5, 0),
                        RotationX = MRANDOM(-25, 25) / 10,
                        RotationY = MRANDOM(-25, 25) / 10,
                        RotationZ = MRANDOM(-25, 25) / 10,
                        Color = C3(1, 0, 0),
                        SoundPitch = MRANDOM(12, 16) / 10
                    })
                else
                    getbloody(v179, 1)
                    WACKYEFFECT({
                        Time = 65,
                        EffectType = "Round Slash",
                        Size = VT(0.3, 0, 0.3),
                        Size2 = VT(0.4, 0, 0.4),
                        Transparency = v179.Transparency,
                        Transparency2 = 1,
                        CFrame = v179.CFrame,
                        MoveToPos = v179.Position + VT(0, MRANDOM(5, 8) / 1.5, 0),
                        MRANDOM(-25, 25) / 10,
                        RotationY = MRANDOM(-25, 25) / 10,
                        RotationZ = MRANDOM(-25, 25) / 10,
                        Material = "Glass",
                        Color = C3(1, 0, 0),
                        SoundID = 0,
                        SoundPitch = MRANDOM(12, 16) / 10,
                        SoundVolume = 2
                    })
                    WACKYEFFECT({
                        Time = 75,
                        EffectType = "Sphere",
                        Transparency = 0.5,
                        Transparency2 = 1,
                        Material = "Neon",
                        SoundID = 0,
                        SoundVolume = 2,
                        Size = VT(4, 4, 4),
                        Size2 = t15[MRANDOM(1, #t15)],
                        CFrame = v179.CFrame,
                        MoveToPos = v179.Position + VT(0, MRANDOM(5, 8) / 1.5, 0),
                        RotationX = MRANDOM(-25, 25) / 10,
                        RotationY = MRANDOM(-25, 25) / 10,
                        RotationZ = MRANDOM(-25, 25) / 10,
                        Color = C3(1, 0, 0),
                        SoundPitch = MRANDOM(12, 16) / 10
                    })
                end

                DamageRemote:FireServer("Remove", v179)
            end
        until #t14 == 0
    end))
end

DamageRemote.OnClientEvent:Connect(function(p198) -- line: 2330
    ApplyDamage2(p198, 999, true)
end)

function BulletDetection(p199, p200, p201) -- line: 2334
    -- upvalues: v2 (copy), LocalPlayer (copy), DamageRemote (copy)
    local v180, v181, v182 = CastProperRay(p199, p200, 2000, Character)

    coroutine.resume(coroutine.create(function() -- line: 2336
        -- upvalues: p201 (copy), v180 (copy), v2 (copy), LocalPlayer (copy), DamageRemote (copy)
        if v180 == nil or v180.Parent == Character or not v180.Parent:FindFirstChildOfClass("Humanoid") and not v180.Parent.Parent:FindFirstChildOfClass("Humanoid") then
            return
        end

        if v180.Parent:FindFirstChildOfClass("Humanoid") then
            if p201 == true then
                if LocalPlayer == v2 then
                    DamageRemote:FireServer("C00l", v180.Parent:FindFirstChildOfClass("Humanoid"))
                end
            else
                getbloody(v180, 3)
                v180.Parent:BreakJoints()

                if v180.Name == "Head" then
                    v180.Name = "HEADSHOT"
                    v180:remove()
                end
            end
        elseif p201 == true and LocalPlayer == v2 then
            DamageRemote:FireServer("C00l", v180.Parent:FindFirstChildOfClass("Humanoid"))
        end
    end))
    SpawnTrail(p199, v181)

    return v180, v181, v182
end

function Morning_Star() -- line: 2371
    -- upvalues: t1 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), v11 (ref), v14 (ref), n1 (ref), v17 (copy)
    v11 = true
    v14 = true

    for _ = 0, 1, 0.1 / Animation_Speed do
        Swait()
        RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, 0, 0 + 0.25 * COS(n1 / 12)) * ANGLES(RAD(0), RAD(0), RAD(0)), 1 / Animation_Speed)
        Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(15 - 2.5 * SIN(n1 / 12)), RAD(0), RAD(0)), 1 / Animation_Speed)
        RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, -0.5) * ANGLES(RAD(0), RAD(0), RAD(-85)) * v8, 1 / Animation_Speed)
        LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.15, -0.5) * ANGLES(RAD(-15), RAD(0), RAD(85)) * v9, 1 / Animation_Speed)
        RightHip.C0 = Clerp(RightHip.C0, CF(1, -1, -0.01) * ANGLES(RAD(-2.5 * SIN(n1 / 12)), RAD(75), RAD(0)) * ANGLES(RAD(-8 - 2.5 * SIN(n1 / 12)), RAD(0), RAD(0)), 1 / Animation_Speed)
        LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -0.5, -0.5) * ANGLES(RAD(-2.5 * SIN(n1 / 12)), RAD(-90), RAD(0)) * ANGLES(RAD(-8 - 2.5 * SIN(n1 / 12)), RAD(0), RAD(0)), 1 / Animation_Speed)
    end

    coroutine.resume(coroutine.create(function() -- line: 2383
        -- upvalues: t1 (copy), v17 (copy)
        local p = t1.Hit.p
        local Strike = CreatePart(3, v17, "Neon", 0, 0, "Really black", "Strike", VT(0, 2000, 0))

        MakeForm(Strike, "Cyl")

        local Strike2 = CreatePart(3, v17, "Neon", 0, 0, "Really black", "Strike", VT(0, 0, 0))

        MakeForm(Strike2, "Ball")

        local Strike3 = CreatePart(3, v17, "Neon", 0, 0.5, "Really black", "Strike", VT(0, 0, 0))

        MakeForm(Strike3, "Ball")
        Strike3.CFrame = CF(p)
        Strike.CFrame = CF(p)
        Strike2.CFrame = CF(p)
        CreateSound(440145570, Strike2, 10, 0.8, false)
        CreateSound(415700134, Strike2, 10, 0.8, false)

        for i = 1, 200 do
            Swait()
            WACKYEFFECT({
                Time = 15,
                EffectType = "Wave",
                Transparency = 0,
                Transparency2 = 1,
                MoveToPos = nil,
                RotationX = 0,
                RotationZ = 0,
                Material = "Neon",
                SoundID = nil,
                SoundPitch = nil,
                SoundVolume = nil,
                Size = VT(0, 0, 0),
                Size2 = VT(Strike2.Size.X * 1.2, i + 5, Strike2.Size.X * 1.2),
                CFrame = Strike2.CFrame * ANGLES(RAD(0), RAD(i), RAD(0)),
                RotationY = i,
                Color = C3(1, 0, 0)
            })
            Strike.Size += VT(0.05, 0, 0.05)
            Strike2.Size += VT(2, 2, 2)
            Strike3.Size = Strike2.Size + VT(3, 3, 3)
            ApplyAoE(Strike2.Position, Strike2.Size.X / 2, true)
        end

        for _ = 1, 45 do
            Swait()
            Strike.Transparency += 0.022222222222222223
            Strike2.Transparency = Strike.Transparency
            Strike3.Transparency = Strike2.Transparency + 0.022222222222222223
        end

        Strike:remove()
        Strike3:remove()
        Strike2:remove()
    end))

    for _ = 0, 1, 0.1 / Animation_Speed do
        Swait()
        RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, 0, 0 + 0.25 * COS(n1 / 12)) * ANGLES(RAD(-35), RAD(0), RAD(0)), 1 / Animation_Speed)
        Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(-15 - 2.5 * SIN(n1 / 12)), RAD(0), RAD(0)), 1 / Animation_Speed)
        RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, -0.15) * ANGLES(RAD(65), RAD(-45), RAD(85)) * v8, 1 / Animation_Speed)
        LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, -0.15) * ANGLES(RAD(65), RAD(45), RAD(-85)) * v9, 1 / Animation_Speed)
        RightHip.C0 = Clerp(RightHip.C0, CF(1, -1, -0.01) * ANGLES(RAD(-35 - 2.5 * SIN(n1 / 12)), RAD(75), RAD(0)) * ANGLES(RAD(-8 - 2.5 * SIN(n1 / 12)), RAD(0), RAD(0)), 1 / Animation_Speed)
        LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -0.5, -0.5) * ANGLES(RAD(-35 - 2.5 * SIN(n1 / 12)), RAD(-90), RAD(0)) * ANGLES(RAD(-8 - 2.5 * SIN(n1 / 12)), RAD(0), RAD(0)), 1 / Animation_Speed)
    end

    v11 = false
    v14 = false
end

function ApplyDamage(p202, p203, _) -- line: 2426
    -- upvalues: v2 (copy)
    local BoolValue = Instance.new("BoolValue", p202.Parent)

    BoolValue.Name = "HitBy" .. v2.Name
    game:GetService("Debris"):AddItem(BoolValue, 0.001)

    local v183 = p203 * 1

    if p202.Health == 0 then
        return
    end

    MRANDOM(1, 100)

    local v184 = v183

    if p202.Health < v183 then
        v184 = math.ceil(p202.Health)

        if v184 == 0 then
            v184 = 0.1
        end
    end

    p202.Health -= v184
end

function ApplyAoE5(p205, p206, p207, p208, p209, p210) -- line: 2442
    local Descendants = workspace:GetDescendants()

    for _, v185 in pairs(Descendants) do
        if v185.ClassName == "Model" and v185 ~= Character then
            local Humanoid = v185:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                local v186 = v185:FindFirstChild("Torso") or v185:FindFirstChild("UpperTorso")

                if v186 and (v186.Position - p205).Magnitude <= p206 then
                    if p210 == true then
                        Banish(v185)
                    else
                        local v187 = MRANDOM(p207, p208)

                        ApplyDamage(Humanoid, v187, v186)
                    end

                    if p209 > 0 then
                        for _, child in pairs(v185:GetChildren()) do
                            if child:IsA("BasePart") then
                                local BodyVelocity = Instance.new("BodyVelocity")

                                BodyVelocity.maxForce = Vector3.new(1E+09, 1E+09, 1E+09)
                                BodyVelocity.velocity = CF(p205, v186.Position).lookVector * p209
                                BodyVelocity.Parent = child
                                Debris:AddItem(BodyVelocity, 0.05)
                            end
                        end
                    end
                end
            end
        end
    end
end

function calamity() -- line: 2472
    -- upvalues: t1 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), v11 (ref), v14 (ref), n1 (ref), v17 (copy)
    v11 = true
    v14 = true

    local v188 = IT("BodyGyro", RootPart)

    v188.D = 15
    v188.P = 2000
    v188.MaxTorque = VT(0, 4E+06, 0)
    CreateSound("341301115", Head, 5, 1.1)
    CreateSound("93724183", Head, 6, 1)

    for i = 1, 200 do
        Swait()
        WACKYEFFECT({
            EffectType = "Round Slash",
            Transparency = 0.5,
            Transparency2 = 1,
            MoveToPos = nil,
            Material = "Neon",
            SoundID = nil,
            SoundPitch = nil,
            SoundVolume = nil,
            Time = MRANDOM(5, 15),
            Size = VT(0, 0, 0),
            Size2 = VT(0.12, 0, 0.12),
            CFrame = RootPart.CFrame * CF(0, -2.8, 0) * ANGLES(RAD(0), RAD(MRANDOM(0, 360)), RAD(0)),
            RotationX = MRANDOM(-50, 50) / 50,
            RotationY = MRANDOM(-50, 50) / 10,
            RotationZ = MRANDOM(-50, 50) / 50,
            Color = C3(0, 0, 0)
        })
        WACKYEFFECT({
            EffectType = "Round Slash",
            Transparency = 0.5,
            Transparency2 = 1,
            MoveToPos = nil,
            Material = "Neon",
            SoundID = nil,
            SoundPitch = nil,
            SoundVolume = nil,
            Time = MRANDOM(5, 15),
            Size = VT(0, 0, 0),
            Size2 = VT(0.1, 0, 0.1),
            CFrame = Torso.CFrame * CF(0, -2.5, 1) * ANGLES(RAD(-35), RAD(MRANDOM(0, 360)), RAD(0)),
            RotationX = MRANDOM(-50, 50) / 50,
            RotationY = MRANDOM(-50, 50) / 10,
            RotationZ = MRANDOM(-50, 50) / 50,
            Color = C3(0.2, 0, 0)
        })
        WACKYEFFECT({
            EffectType = "Round Slash",
            Transparency = 0.5,
            Transparency2 = 1,
            MoveToPos = nil,
            Material = "Neon",
            SoundID = nil,
            SoundPitch = nil,
            SoundVolume = nil,
            Time = MRANDOM(5, 15),
            Size = VT(0, 0, 0),
            Size2 = VT(0.16, 0, 0.16),
            CFrame = Torso.CFrame * CF(0, -2.5, 1) * ANGLES(RAD(-45), RAD(MRANDOM(0, 360)), RAD(0)),
            RotationX = MRANDOM(-50, 50) / 50,
            RotationY = MRANDOM(-50, 50) / 10,
            RotationZ = MRANDOM(-50, 50) / 50,
            Color = C3(0.3, 0, 0)
        })
        WACKYEFFECT({
            Time = 5,
            EffectType = "Sphere",
            Transparency = 0.5,
            Transparency2 = 1,
            MoveToPos = nil,
            RotationX = 0,
            RotationY = 0,
            RotationZ = 0,
            Material = "Neon",
            SoundID = nil,
            SoundPitch = nil,
            SoundVolume = nil,
            Size = VT(i, i, i) / 150,
            Size2 = VT(0, 0, 0),
            CFrame = Head.CFrame * CF(0, -0.25, -1),
            Color = C3(0.4, 0, 0)
        })
        v188.cframe = CF(RootPart.Position, t1.Hit.p)
        RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, 0.1, -0.05 + 0.05 * COS(n1 / 12)) * ANGLES(RAD(-15), RAD(0), RAD(0)), 0.05 / Animation_Speed)
        Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(-25 - 2.5 * SIN(n1 / 12)), RAD(0), RAD(0)), 0.05 / Animation_Speed)
        RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(-20), RAD(0), RAD(12)) * v8, 0.05 / Animation_Speed)
        LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(-20), RAD(0), RAD(-12)) * v9, 0.05 / Animation_Speed)
        RightHip.C0 = Clerp(RightHip.C0, CF(1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(-15), RAD(90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(0)), 0.05 / Animation_Speed)
        LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(-15), RAD(-90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(0)), 0.05 / Animation_Speed)
    end

    v188:remove()

    for _ = 0, 0.3, 0.1 / Animation_Speed do
        Swait()
        WACKYEFFECT({
            Time = 25,
            EffectType = "Sphere",
            Transparency = 0.5,
            Transparency2 = 1,
            MoveToPos = nil,
            RotationX = 0,
            RotationY = 0,
            RotationZ = 0,
            Material = "Neon",
            SoundID = nil,
            SoundPitch = nil,
            SoundVolume = nil,
            Size = VT(200, 200, 200) / 150,
            Size2 = VT(0, 0, 0),
            CFrame = Head.CFrame * CF(0, -0.25, -1),
            Color = C3(0.5, 0, 0.5)
        })
        RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, -0.1, -0.05 + 0.05 * COS(n1 / 12)) * ANGLES(RAD(15), RAD(0), RAD(0)), 0.5 / Animation_Speed)
        Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(-15 - 2.5 * SIN(n1 / 12)), RAD(0), RAD(0)), 0.5 / Animation_Speed)
        RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(-20), RAD(0), RAD(12)) * v8, 0.5 / Animation_Speed)
        LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(-20), RAD(0), RAD(-12)) * v9, 0.5 / Animation_Speed)
        RightHip.C0 = Clerp(RightHip.C0, CF(1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(15), RAD(90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(0)), 0.5 / Animation_Speed)
        LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(15), RAD(-90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(0)), 0.5 / Animation_Speed)
    end

    coroutine.resume(coroutine.create(function() -- line: 2591
        -- upvalues: t1 (copy), v17 (copy)
        local DOOM = CreatePart(3, v17, "Neon", 0, 0, "Dark Orange", "DOOM", VT(1, 1, 1))

        MakeForm(DOOM, "Ball")
        CreateSound(463593339, DOOM, 8, 1, false)
        DOOM.CFrame = CF(Head.Position, t1.Hit.p) * CF(0, 0, -2)

        for _ = 1, 500 do
            Swait()
            DOOM.CFrame *= CF(0, 0, -2)

            if Raycast(DOOM.Position, DOOM.CFrame.lookVector, 2.2, Character) ~= nil then
                break
            end
        end

        CreateSound(325132788, v17, 8, 1, false)

        for _ = 1, 120 do
            Swait()
            WACKYEFFECT({
                Time = 85,
                EffectType = "Sphere",
                Transparency = 0.5,
                Transparency2 = 1,
                MoveToPos = nil,
                Material = "Neon",
                SoundID = nil,
                SoundPitch = nil,
                SoundVolume = nil,
                Size = DOOM.Size,
                Size2 = VT(0, 9000, 0),
                CFrame = DOOM.CFrame * ANGLES(RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360))),
                RotationX = MRANDOM(-50, 50) / 10,
                RotationY = MRANDOM(-50, 50) / 10,
                RotationZ = MRANDOM(-50, 50) / 10,
                Color = C3(0.6, 0, 0.6)
            })
            DOOM.Size -= VT(1, 1, 1) / 120
        end

        Swait(5)
        ApplyAoE5(DOOM.Position, 435, 65, 65, 600, true)

        for i = 1, 10 do
            WACKYEFFECT({
                EffectType = "Slash",
                Transparency = 0.5,
                Transparency2 = 1,
                MoveToPos = nil,
                Material = "Neon",
                SoundID = nil,
                SoundPitch = nil,
                SoundVolume = nil,
                Time = i * 5 + 85,
                Size = VT(9, 0, 9),
                Size2 = VT(32, 0, 32),
                CFrame = DOOM.CFrame * ANGLES(RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360))),
                RotationX = MRANDOM(-50, 50) / 50,
                RotationY = MRANDOM(-50, 50) / 10,
                RotationZ = MRANDOM(-50, 50) / 50,
                Color = C3(0, 0, 0)
            })
            WACKYEFFECT({
                EffectType = "Swirl",
                Transparency = 0.5,
                Transparency2 = 1,
                MoveToPos = nil,
                Material = "Neon",
                SoundID = nil,
                SoundPitch = nil,
                SoundVolume = nil,
                Time = i * 5 + 185,
                Size = VT(25, 25, 25),
                Size2 = VT(900, 900, 900) + VT(35, 35, 35) * i,
                CFrame = DOOM.CFrame * ANGLES(RAD(0), RAD(MRANDOM(0, 360)), RAD(0)),
                RotationX = MRANDOM(-50, 50) / 50,
                RotationY = MRANDOM(-50, 50) / 10,
                RotationZ = MRANDOM(-50, 50) / 50,
                Color = C3(1, 0.5, 0.5)
            })
            WACKYEFFECT({
                EffectType = "Round Slash",
                Transparency = 0.5,
                Transparency2 = 1,
                MoveToPos = nil,
                Material = "Neon",
                SoundID = nil,
                SoundPitch = nil,
                SoundVolume = nil,
                Time = i * 5 + 285,
                Size = VT(6, 0, 6),
                Size2 = VT(22, 0, 22),
                CFrame = DOOM.CFrame * ANGLES(RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360))),
                RotationX = MRANDOM(-50, 50) / 50,
                RotationY = MRANDOM(-50, 50) / 10,
                RotationZ = MRANDOM(-50, 50) / 50,
                Color = C3(1, 1, 0)
            })
            WACKYEFFECT({
                EffectType = "Sphere",
                Transparency = 0.5,
                Transparency2 = 1,
                MoveToPos = nil,
                RotationX = 0,
                RotationY = 0,
                RotationZ = 0,
                Material = "Neon",
                SoundID = nil,
                SoundPitch = 0,
                SoundVolume = 0,
                Time = i * 5 + 285,
                Size = VT(850, 850, 850),
                Size2 = VT(1050, 1050, 1050) + VT(35, 35, 35) * i,
                CFrame = DOOM.CFrame,
                Color = C3(0, 1, 1)
            })
        end

        wait(1)
        WACKYEFFECT({
            Time = 75,
            EffectType = "Sphere",
            Transparency = 0.8,
            Transparency2 = 1,
            MoveToPos = nil,
            RotationX = 0,
            RotationY = 0,
            RotationZ = 0,
            Material = "Neon",
            SoundID = nil,
            SoundPitch = 0,
            SoundVolume = 0,
            Size = VT(550, 550, 550),
            Size2 = VT(6500, 6500, 6500),
            CFrame = DOOM.CFrame,
            Color = C3(1, 1, 1)
        })

        for i = 1, 15 do
            Swait()
            ApplyAoE5(DOOM.Position, i * 85 + 435, 3, 3, 100, true)
            WACKYEFFECT({
                Time = 85,
                EffectType = "Sphere",
                Transparency = 0.5,
                Transparency2 = 1,
                MoveToPos = nil,
                Material = "Neon",
                SoundID = nil,
                SoundPitch = nil,
                SoundVolume = nil,
                Size = VT(95, 95, 95),
                Size2 = VT(0, 6500, 0),
                CFrame = DOOM.CFrame * ANGLES(RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360)), RAD(MRANDOM(0, 360))),
                RotationX = MRANDOM(-50, 50) / 10,
                RotationY = MRANDOM(-50, 50) / 10,
                RotationZ = MRANDOM(-50, 50) / 10,
                Color = C3(0, 0, 0)
            })
        end

        DOOM:remove()
    end))
    WACKYEFFECT({
        Time = 25,
        EffectType = "Ring",
        Transparency = 0.7,
        Transparency2 = 1,
        MoveToPos = nil,
        RotationX = 0,
        RotationY = 0,
        RotationZ = 0,
        Material = "Neon",
        SoundID = nil,
        SoundPitch = nil,
        SoundVolume = nil,
        Size = VT(0, 0, 0),
        Size2 = VT(9.75, 9.75, 0),
        CFrame = Head.CFrame * CF(0, -0.25, -0.75),
        Color = C3(1, 0, 0)
    })
    WACKYEFFECT({
        Time = 50,
        EffectType = "Ring",
        Transparency = 0.7,
        Transparency2 = 1,
        MoveToPos = nil,
        RotationX = 0,
        RotationY = 0,
        RotationZ = 0,
        Material = "Neon",
        SoundID = nil,
        SoundPitch = nil,
        SoundVolume = nil,
        Size = VT(0, 0, 0),
        Size2 = VT(35, 35, 0),
        CFrame = Head.CFrame * CF(0, -0.25, -0.75),
        Color = C3(0.4, 0.1, 0)
    })

    for _ = 0, 0.3, 0.1 / Animation_Speed do
        Swait()
        RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, -0.1, -0.05 + 0.05 * COS(n1 / 12)) * ANGLES(RAD(15), RAD(0), RAD(0)), 0.5 / Animation_Speed)
        Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(-15 - 2.5 * SIN(n1 / 12)), RAD(0), RAD(0)), 0.5 / Animation_Speed)
        RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(-20), RAD(0), RAD(12)) * v8, 0.5 / Animation_Speed)
        LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(-20), RAD(0), RAD(-12)) * v9, 0.5 / Animation_Speed)
        RightHip.C0 = Clerp(RightHip.C0, CF(1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(15), RAD(90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(0)), 0.5 / Animation_Speed)
        LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(15), RAD(-90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(0)), 0.5 / Animation_Speed)
    end

    v11 = false
    v14 = false
end

function Taunt() -- line: 2796
    -- upvalues: v6 (copy), v7 (copy), v8 (copy), v9 (copy), v11 (ref), v14 (ref), n1 (ref)
    v11 = true
    v14 = true
    CreateSound(967069404, Head, 10, 0.9, false)

    for _ = 0, 4, 0.1 / Animation_Speed do
        Swait()
        RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, 0, 0 + 0.05 * COS(n1 / 2)) * ANGLES(RAD(10), RAD(0), RAD(0)), 0.5 / Animation_Speed)
        Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(-10), RAD(0), RAD(0)), 0.5 / Animation_Speed)
        RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(90), RAD(COS(n1 * 10 / 2)), RAD(0)) * v8, 0.5 / Animation_Speed)
        LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(COS(n1 * -10 / 2)), RAD(COS(n1 * -10 / 2)), RAD(-8)) * v9, 0.5 / Animation_Speed)
        RightHip.C0 = Clerp(RightHip.C0, CF(1, -1 - 0.05 * COS(n1 / 2), -0.01) * ANGLES(RAD(10), RAD(75), RAD(0)) * ANGLES(RAD(-7), RAD(0), RAD(0)), 0.5 / Animation_Speed)
        LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -1 - 0.05 * COS(n1 / 2), -0.01) * ANGLES(RAD(10), RAD(-75), RAD(0)) * ANGLES(RAD(-7), RAD(0), RAD(0)), 0.5 / Animation_Speed)
    end

    v11 = false
    v14 = false
end

function Zone() -- line: 2814
    -- upvalues: t1 (copy), Position (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), v11 (ref), v14 (ref), n1 (ref), v15 (ref), Hole (copy)
    v11 = true
    v14 = true

    local v189 = IT("BodyGyro", RootPart)

    v189.D = 175
    v189.P = 20000
    v189.MaxTorque = VT(0, 40000, 0)
    v189.cframe = CF(RootPart.Position, t1.Hit.p)

    for _ = 0, 0.3, 0.1 / Animation_Speed do
        Swait()
        v189.cframe = CF(RootPart.Position, t1.Hit.p)
        RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, 0, 0 + 0.05 * COS(n1 / 12)) * ANGLES(RAD(0), RAD(0), RAD(35)), 0.15 / Animation_Speed)
        Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(0), RAD(0), RAD(-35)), 0.5 / Animation_Speed)
        RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(90), RAD(MRANDOM(-10, 10)), RAD(35)) * v8, 0.5 / Animation_Speed)
        LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(-12)) * v9, 0.5 / Animation_Speed)
        RightHip.C0 = Clerp(RightHip.C0, CF(1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(0), RAD(70), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.15 / Animation_Speed)
        LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(0), RAD(-78), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.15 / Animation_Speed)
    end

    repeat
        for _ = 0, 0.1, 0.1 / Animation_Speed do
            Swait()
            v189.cframe = CF(RootPart.Position, t1.Hit.p)
            RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, 0, 0 + 0.05 * COS(n1 / 12)) * ANGLES(RAD(0), RAD(0), RAD(35)), 0.15 / Animation_Speed)
            Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(0), RAD(0), RAD(-35)), 0.5 / Animation_Speed)
            RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(90), RAD(MRANDOM(-10, 10)), RAD(35)) * v8, 0.5 / Animation_Speed)
            LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(-12)) * v9, 0.5 / Animation_Speed)
            RightHip.C0 = Clerp(RightHip.C0, CF(1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(0), RAD(70), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.15 / Animation_Speed)
            LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(0), RAD(-78), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.15 / Animation_Speed)
        end

        local _, v190 = Raycast(RootPart.Position, CF(RootPart.Position, RootPart.Position + VT(0, -1, 0)).lookVector, 25, Character)

        BulletDetection(Hole.Position, t1.Hit.p, true)

        local _, v191 = CastProperRay(Hole.Position, Position, 1000, Character)
        local Magnitude = (v191 - Hole.Position).Magnitude

        WACKYEFFECT({
            Time = 12,
            EffectType = "Block",
            Transparency = 0,
            Transparency2 = 1,
            MoveToPos = nil,
            RotationX = 0,
            RotationY = 0,
            RotationZ = 0,
            Material = "Neon",
            SoundID = 299364999,
            SoundPitch = 1.6,
            SoundVolume = 0.8,
            Size = VT(0, 0, 0),
            Size2 = VT(0.8, 0.8, 0.8),
            CFrame = CF(Hole.CFrame.p),
            Color = C3(1, 0, 0)
        })
        WACKYEFFECT({
            Time = 8,
            EffectType = "Box",
            Transparency = 0,
            Transparency2 = 1,
            MoveToPos = nil,
            RotationX = 0,
            RotationY = 0,
            RotationZ = 0,
            Material = "Neon",
            SoundID = nil,
            SoundPitch = nil,
            SoundVolume = nil,
            Size = VT(0, 0, Magnitude),
            Size2 = VT(0.1, 0.1, Magnitude),
            CFrame = CF(Hole.CFrame.p, v191) * CF(0, 0, -Magnitude / 2),
            Color = C3(1, 0, 0)
        })
        SHAKECAM(v190, 3, 3, 3)

        for _ = 0, 0.01, 0.1 / Animation_Speed do
            Swait()
            v189.cframe = CF(RootPart.Position, t1.Hit.p)
            RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, 0, 0 + 0.05 * COS(n1 / 12)) * ANGLES(RAD(0), RAD(0), RAD(35)), 0.15 / Animation_Speed)
            Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(0), RAD(0), RAD(-35)), 0.5 / Animation_Speed)
            RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0.3) * ANGLES(RAD(100), RAD(MRANDOM(-10, 10)), RAD(35)) * v8, 0.5 / Animation_Speed)
            LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(-12)) * v9, 0.5 / Animation_Speed)
            RightHip.C0 = Clerp(RightHip.C0, CF(1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(0), RAD(70), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.15 / Animation_Speed)
            LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(0), RAD(-78), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.15 / Animation_Speed)
        end
    until v15 == false

    for _ = 0, 1, 0.1 / Animation_Speed do
        Swait()
        RootJoint.C0 = Clerp(RootJoint.C0, v6 * CF(0, 0, 0 + 0.05 * COS(n1 / 12)) * ANGLES(RAD(0), RAD(0), RAD(35)), 0.15 / Animation_Speed)
        Neck.C0 = Clerp(Neck.C0, v7 * CF(0, 0, 0) * ANGLES(RAD(0), RAD(0), RAD(-35)), 0.5 / Animation_Speed)
        RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(90), RAD(0), RAD(35)) * v8, 0.5 / Animation_Speed)
        LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(-12)) * v9, 0.5 / Animation_Speed)
        RightHip.C0 = Clerp(RightHip.C0, CF(1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(0), RAD(70), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.15 / Animation_Speed)
        LeftHip.C0 = Clerp(LeftHip.C0, CF(-1, -1 - 0.05 * COS(n1 / 12), -0.01) * ANGLES(RAD(0), RAD(-78), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.15 / Animation_Speed)
    end

    v189:Remove()
    v11 = false
    v14 = false
end

Humanoid.Animator.Parent = nil

function MouseDown(_) -- line: 2888
end

function MouseUp(_) -- line: 2894
    -- upvalues: v13 (ref)
    v13 = false
end

function KeyDown(p213) -- line: 2898
    -- upvalues: v11 (ref), v15 (ref)
    v15 = true

    if p213 == "z" and v11 == false then
        Zone()
    end

    if p213 == "t" and v11 == false then
        Taunt()
    end

    if p213 == "c" and v11 == false then
        Morning_Star()
    end

    if p213 == "e" and v11 == false then
        calamity()
    end
end

function KeyUp(_) -- line: 2917
    -- upvalues: v15 (ref)
    v15 = false
end

t1.Button1Down:connect(function(p215) -- line: 2921
    MouseDown(p215)
end)
t1.Button1Up:connect(function(p216) -- line: 2924
    MouseUp(p216)
end)
t1.KeyDown:connect(function(p217) -- line: 2927
    KeyDown(p217)
end)
t1.KeyUp:connect(function(p218) -- line: 2930
    KeyUp(p218)
end)

function unanchor() -- line: 2938
    -- upvalues: Model2 (copy)
    g = Model2:GetChildren()

    for i = 1, #g do
        if g[i].ClassName == "Part" then
            g[i].Anchored = false
        end
    end
end

local v192 = script["tile foot step"]

v192.Parent = Torso
v192.PlaybackSpeed = 1.8518518518518519
spawn(function() -- line: 2951
    -- upvalues: v10 (ref), v192 (copy)
    while wait() do
        if v10 == "Walk" then
            v192.Playing = true
        else
            v192.Playing = false
        end

        if v192.Playing == false then
            v192.TimePosition = 0
        end
    end
end)
Humanoid.Changed:connect(function(p219) -- line: 2967
    if p219 == "Jump" and Disable_Jump == true then
        Humanoid.Jump = false
    end
end)

local v193 = Vector3.new(0, 0, 0)

if LocalPlayer == v2 then
    spawn(function() -- line: 2979
        -- upvalues: Movement (copy)
        while true do
            local t17 = {}
            local t18 = {}

            for _ = 1, 10 do
                table.insert(t17, RootPart.CFrame)
                table.insert(t18, RootPart.Velocity)
                script.ArtificialHB2.Event:wait()
            end

            Movement:FireServer(t17, t18)
        end
    end)
    spawn(function() -- line: 2991
        -- upvalues: v2 (copy)
        while true do
            game:GetService("RunService").RenderStepped:wait()
            RealRoot = workspace.Terrain:WaitForChild(v2.Name .. " tracker")
            RealRoot.CFrame = RootPart.CFrame
        end
    end)
    Movement.OnClientEvent:Connect(function() -- line: 2998
    end)
end

if LocalPlayer ~= v2 then
    local v194 = RootPart.Position

    Movement.OnClientEvent:Connect(function(p220, p221) -- line: 3005
        -- upvalues: MoveType (copy), v193 (ref), v194 (ref)
        for v195, _ in pairs(p220) do
            v193 = p221[v195]

            if p220[v195].p ~= v194 then
                if MoveType.Value == "Remote" then
                    RootPart.CFrame = p220[v195]
                end

                v194 = p220[v195].p
                script.ArtificialHB2.Event:wait()
            end
        end
    end)
    spawn(function() -- line: 3017
        -- upvalues: v2 (copy), MoveType (copy)
        while true do
            game:GetService("RunService").RenderStepped:wait()
            RealRoot = workspace.Terrain:WaitForChild(v2.Name .. " tracker")

            if MoveType.Value == "Smooth" then
                RootPart.CFrame = RealRoot.CFrame
            end
        end
    end)
end

while true do
    Swait()
    Animate.Parent = nil

    if Character:FindFirstChildOfClass("Humanoid") == nil then
        Humanoid = IT("Humanoid", Character)
    end

    for _, v196 in next, Humanoid:GetPlayingAnimationTracks() do
        v196:Stop()
    end

    local v197 = Humanoid.WalkSpeed * 2
    local magnitude = (v193 * Vector3.new(1, 0, 1)).magnitude

    y = v193.Y

    if LocalPlayer == v2 then
        magnitude = (RootPart.Velocity * Vector3.new(1, 0, 1)).magnitude
        y = RootPart.Velocity.Y
    end

    y = RootPart.Velocity.y
    v33 = Raycast(RootPart.Position, CF(RootPart.Position, RootPart.Position + VT(0, -1, 0)).lookVector, 5, Character)

    local v198 = 6 / (Humanoid.WalkSpeed / 16)

    n1 += v16

    local _COS, v199, _SIN, v200, v201, v202, v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213, _SIN2, v215, _SIN3, v217, v218, v219, _RAD, v220, v221, v223, v224, _ANGLES, _RAD2, v226, _RightHip, _Clerp, C0, v227, v228, v229, v230

    if v10 == "Walk" and magnitude > 1 then
        _RightHip = RootJoint
        _Clerp = Clerp
        C0 = RootJoint.C1
        v224 = CF
        _COS = COS
        v199 = v198 / 2
        _RightHip.C1 = _Clerp(C0, v6 * v224(0, 0, -0.15 * _COS(n1 / v199)) * ANGLES(RAD(-y), RAD(0) - RootPart.RotVelocity.Y / 75, RAD(0)), 2 * (Humanoid.WalkSpeed / 16) / Animation_Speed)
        _RightHip = Neck
        _Clerp = Clerp
        C0 = Neck.C1
        v221 = CF(0, -0.5, 0) * ANGLES(RAD(-90), RAD(0), RAD(180))
        v224 = ANGLES
        _ANGLES = RAD
        _SIN = SIN
        v200 = v198 / 2
        _RightHip.C1 = _Clerp(C0, v221 * v224(_ANGLES(2.5 * _SIN(n1 / v200)), RAD(0), RAD(0) - Head.RotVelocity.Y / 25), 0.2 * (Humanoid.WalkSpeed / 16) / Animation_Speed)
        RightHip.C1 = Clerp(RightHip.C1, CF(0.5, 0.875 - 0.555 * SIN(n1 / v198) - 0.15 * COS(n1 / v198 * 2), -0.7 * COS(n1 / v198) + 0.2 + 0.2 * COS(n1 / v198)) * ANGLES(RAD(0), RAD(90), RAD(-y)) * ANGLES(RAD(0) - RightLeg.RotVelocity.Y / 75, RAD(0), RAD(85 * COS(n1 / v198))), 0.2 * (Humanoid.WalkSpeed / 16) / Animation_Speed)
        LeftHip.C1 = Clerp(LeftHip.C1, CF(-0.5, 0.875 + 0.555 * SIN(n1 / v198) - 0.15 * COS(n1 / v198 * 2), 0.7 * COS(n1 / v198) + 0.2 + -0.2 * COS(n1 / v198)) * ANGLES(RAD(0), RAD(-90), RAD(-y)) * ANGLES(RAD(0) + LeftLeg.RotVelocity.Y / 75, RAD(0), RAD(85 * COS(n1 / v198))), 0.2 * (Humanoid.WalkSpeed / 16) / Animation_Speed)

        local v231 = y > 1

        if v231 then
            v201 = v33 == nil
        end

        if not v231 or not v201 then
            local v232 = y < -1

            if v232 then
                v206 = v33 == nil
            end

            if not v232 or not v206 then
                local v233 = magnitude < 1

                if v233 then
                    v212 = v33 == nil
                end

                if not v233 or v212 then
                    if magnitude > 1 and v33 ~= nil then
                        v10 = "Walk"

                        if v11 == false then
                            _RightHip = RootJoint
                            _Clerp = Clerp
                            C0 = RootJoint.C0
                            v221 = v6 * CF(0, 0.3, 0)
                            v224 = ANGLES
                            _ANGLES = RAD(16)
                            _RAD2 = RAD(0)
                            _RAD = RAD
                            v200 = COS
                            v220 = n1
                            _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(15 * v200(v220 / v198))), 0.15 / Animation_Speed)
                            _RightHip = Neck
                            _Clerp = Clerp
                            C0 = Neck.C0
                            v221 = v7 * CF(0, 0, 0)
                            v224 = ANGLES
                            _ANGLES = RAD(-16 - 8.5 * SIN(n1 / v198))
                            _RAD2 = RAD(0)
                            _RAD = RAD
                            v200 = COS
                            v223 = n1
                            _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(-10 * v200(v223 / v198))), 0.15 / Animation_Speed)
                            RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(165), RAD(-10), RAD(6)) * v8, 0.15 / Animation_Speed)
                            _RightHip = LeftShoulder
                            _Clerp = Clerp
                            C0 = LeftShoulder.C0
                            v224 = CF(-1.5, 0.5, 0)
                            _ANGLES = ANGLES
                            _RAD2 = RAD(-(8 + v197 * 1.25) * COS(n1 / v198))
                            _RAD = RAD(0)
                            _SIN = RAD
                            v199 = COS
                            v226 = n1
                            _RightHip.C0 = _Clerp(C0, v224 * _ANGLES(_RAD2, _RAD, _SIN(-22 * v199(v226 / v198))) * v9, 1 / Animation_Speed)
                            _RightHip = RightHip
                            _Clerp = Clerp
                            C0 = RightHip.C0
                            v224 = CF(1, -1, 0)
                            _ANGLES = ANGLES
                            _RAD2 = RAD(0)
                            _RAD = RAD
                            _SIN2 = COS
                            v227 = n1
                            v221 = v224 * _ANGLES(_RAD2, _RAD(86 - 35 * _SIN2(v227 / v198)), RAD(0))
                            v224 = ANGLES
                            _ANGLES = RAD(0)
                            _RAD2 = RAD
                            _COS = COS
                            v228 = n1
                            _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2(10 * _COS(v228 / v198)), RAD(0)), 0.15 / Animation_Speed)
                            _RightHip = LeftHip
                            _Clerp = Clerp
                            C0 = LeftHip.C0
                            v224 = CF(-1, -1, 0)
                            _ANGLES = ANGLES
                            _RAD2 = RAD(0)
                            _RAD = RAD
                            _SIN2 = COS
                            v229 = n1
                            v221 = v224 * _ANGLES(_RAD2, _RAD(-86 - 35 * _SIN2(v229 / v198)), RAD(0))
                            v224 = ANGLES
                            _ANGLES = RAD(0)
                            _RAD2 = RAD
                            _COS = COS
                            v230 = n1
                            _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2(10 * _COS(v230 / v198)), RAD(0)), 0.15 / Animation_Speed)
                        end
                    end
                else
                    v10 = "Idle"

                    if v11 == false then
                        _RightHip = RootJoint
                        _Clerp = Clerp
                        C0 = RootJoint.C0
                        v224 = CF
                        v199 = SIN
                        v213 = n1
                        _RightHip.C0 = _Clerp(C0, v6 * v224(0, 0, 0 - 0.1 * v199(v213 / 25)) * ANGLES(RAD(0), RAD(0), RAD(25)), 0.15 / Animation_Speed)
                        _RightHip = Neck
                        _Clerp = Clerp
                        C0 = Neck.C0
                        v221 = v7 * CF(0, 0, 0)
                        v224 = ANGLES
                        _ANGLES = RAD(0)
                        _RAD2 = RAD(8 * SIN(n1 / 26))
                        _RAD = RAD
                        _SIN2 = SIN
                        v215 = n1
                        _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(-25 - 8.5 * _SIN2(v215 / 25))), 0.15 / Animation_Speed)
                        _RightHip = RightShoulder
                        _Clerp = Clerp
                        C0 = RightShoulder.C0
                        v224 = CF(1.5, 0.5, 0)
                        _ANGLES = ANGLES
                        _RAD2 = RAD(15 - 1 * SIN(n1 / 26))
                        _RAD = RAD(-10)
                        _SIN = RAD
                        _SIN3 = SIN
                        v217 = n1
                        _RightHip.C0 = _Clerp(C0, v224 * _ANGLES(_RAD2, _RAD, _SIN(6 + 8.5 * _SIN3(v217 / 25))) * v8, 0.15 / Animation_Speed)
                        LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.4, -0) * ANGLES(RAD(0), RAD(0), RAD(-20)) * v9, 0.15 / Animation_Speed)
                        _RightHip = RightHip
                        _Clerp = Clerp
                        C0 = RightHip.C0
                        v224 = CF
                        v200 = SIN
                        v218 = n1
                        _RightHip.C0 = _Clerp(C0, v224(1, -1 + 0.1 * v200(v218 / 25), -0.01) * ANGLES(RAD(0), RAD(70), RAD(0)) * ANGLES(RAD(-2), RAD(0), RAD(0)), 0.15 / Animation_Speed)
                        _RightHip = LeftHip
                        _Clerp = Clerp
                        C0 = LeftHip.C0
                        v224 = CF
                        v200 = SIN
                        v219 = n1
                        _RightHip.C0 = _Clerp(C0, v224(-1, -1 + 0.1 * v200(v219 / 25), -0.01) * ANGLES(RAD(0), RAD(-85), RAD(0)) * ANGLES(RAD(-2), RAD(0), RAD(0)), 0.15 / Animation_Speed)
                    end
                end
            else
                v10 = "Fall"

                if v11 == false then
                    _RightHip = RootJoint
                    _Clerp = Clerp
                    C0 = RootJoint.C0
                    v224 = CF
                    v199 = COS
                    v207 = n1
                    v221 = v6 * v224(0, 0, 0 + 0.05 * v199(v207 / 12))
                    v224 = ANGLES
                    _ANGLES = RAD(-8)
                    _RAD2 = RAD(0)
                    _RAD = RAD
                    v200 = SIN
                    v208 = n1
                    _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(8 * v200(v208 / 8))), 0.5 / Animation_Speed)
                    _RightHip = Neck
                    _Clerp = Clerp
                    C0 = Neck.C0
                    v221 = v7 * CF(0, 0, 0)
                    v224 = ANGLES
                    _ANGLES = RAD(15)
                    _RAD2 = RAD(0)
                    _RAD = RAD
                    v200 = SIN
                    v209 = n1
                    _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(8 * v200(v209 / 8))), 0.5 / Animation_Speed)
                    RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(45)) * v8, 0.5 / Animation_Speed)
                    LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(-45)) * v9, 0.5 / Animation_Speed)
                    _RightHip = RightHip
                    _Clerp = Clerp
                    C0 = RightHip.C0
                    v224 = CF
                    v200 = COS
                    v210 = n1
                    _RightHip.C0 = _Clerp(C0, v224(1, -1 - 0.05 * v200(v210 / 12), -0.01) * ANGLES(RAD(0), RAD(90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(15)), 0.5 / Animation_Speed)
                    _RightHip = LeftHip
                    _Clerp = Clerp
                    C0 = LeftHip.C0
                    v224 = CF
                    v200 = COS
                    v211 = n1
                    _RightHip.C0 = _Clerp(C0, v224(-1, -1 - 0.05 * v200(v211 / 12), -0.01) * ANGLES(RAD(0), RAD(-90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(0)), 0.5 / Animation_Speed)
                end
            end
        else
            v10 = "Jump"

            if v11 == false then
                _RightHip = RootJoint
                _Clerp = Clerp
                C0 = RootJoint.C0
                v224 = CF
                v199 = COS
                v202 = n1
                _RightHip.C0 = _Clerp(C0, v6 * v224(0, 0, 0 + 0.05 * v199(v202 / 12)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.5 / Animation_Speed)
                _RightHip = Neck
                _Clerp = Clerp
                C0 = Neck.C0
                v221 = v7 * CF(0, 0, 0)
                v224 = ANGLES
                _ANGLES = RAD
                v200 = SIN
                v203 = n1
                _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES(-25 - 2.5 * v200(v203 / 12)), RAD(0), RAD(0)), 0.5 / Animation_Speed)
                RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(0)) * v8, 0.5 / Animation_Speed)
                LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(-0)) * v9, 0.5 / Animation_Speed)
                _RightHip = RightHip
                _Clerp = Clerp
                C0 = RightHip.C0
                v224 = CF
                v200 = COS
                v204 = n1
                _RightHip.C0 = _Clerp(C0, v224(1, -1 - 0.05 * v200(v204 / 12), -0.01) * ANGLES(RAD(0), RAD(90), RAD(0)) * ANGLES(RAD(-4), RAD(0), RAD(15)), 0.5 / Animation_Speed)
                _RightHip = LeftHip
                _Clerp = Clerp
                C0 = LeftHip.C0
                v224 = CF
                v200 = COS
                v205 = n1
                _RightHip.C0 = _Clerp(C0, v224(-1, -1 - 0.05 * v200(v205 / 12), -0.01) * ANGLES(RAD(0), RAD(-90), RAD(0)) * ANGLES(RAD(-4), RAD(0), RAD(0)), 0.5 / Animation_Speed)
            end
        end

        unanchor()
        Humanoid.MaxHealth = "inf"
        Humanoid.Health = "inf"

        if v14 == false then
            Disable_Jump = false
            Humanoid.WalkSpeed = 25
        elseif v14 == true then
            Disable_Jump = true
            Humanoid.WalkSpeed = 0
        end

        v12.SoundId = "rbxassetid://" .. 4788658709
        v12.Looped = true
        v12.Pitch = 1
        v12.Volume = 6
        v12.Playing = true
        v12.EmitterSize = 35

        if v12.Parent == RootPart then
            if FIXING == false then
                TIMESTAMP = v12.TimePosition
            else
                FIXING = false
            end
        else
            print("Fixing music")
            v12 = IT("Sound", RootPart)
            v12.SoundId = "rbxassetid://" .. 4788658709
            v12.Looped = true
            v12.Pitch = 1
            v12.Volume = 6
            v12.Playing = true
            v12.EmitterSize = 25
            v12.TimePosition = TIMESTAMP
            FIXING = true
        end

        continue
    end

    if v10 ~= "Walk" or magnitude < 1 then
        RootJoint.C1 = Clerp(RootJoint.C1, v6 * CF(0, 0, 0) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.2 / Animation_Speed)
        Neck.C1 = Clerp(Neck.C1, CF(0, -0.5, 0) * ANGLES(RAD(-90), RAD(0), RAD(180)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.2 / Animation_Speed)
        RightHip.C1 = Clerp(RightHip.C1, CF(0.5, 1, 0) * ANGLES(RAD(0), RAD(85), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.2 / Animation_Speed)
        LeftHip.C1 = Clerp(LeftHip.C1, CF(-0.5, 1, 0) * ANGLES(RAD(0), RAD(-85), RAD(0)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.2 / Animation_Speed)
    end

    if y > 1 then
        v201 = v33 == nil

        if v201 then
            v10 = "Jump"

            if v11 == false then
                _RightHip = RootJoint
                _Clerp = Clerp
                C0 = RootJoint.C0
                v224 = CF
                v199 = COS
                v202 = n1
                _RightHip.C0 = _Clerp(C0, v6 * v224(0, 0, 0 + 0.05 * v199(v202 / 12)) * ANGLES(RAD(0), RAD(0), RAD(0)), 0.5 / Animation_Speed)
                _RightHip = Neck
                _Clerp = Clerp
                C0 = Neck.C0
                v221 = v7 * CF(0, 0, 0)
                v224 = ANGLES
                _ANGLES = RAD
                v200 = SIN
                v203 = n1
                _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES(-25 - 2.5 * v200(v203 / 12)), RAD(0), RAD(0)), 0.5 / Animation_Speed)
                RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(0)) * v8, 0.5 / Animation_Speed)
                LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(-0)) * v9, 0.5 / Animation_Speed)
                _RightHip = RightHip
                _Clerp = Clerp
                C0 = RightHip.C0
                v224 = CF
                v200 = COS
                v204 = n1
                _RightHip.C0 = _Clerp(C0, v224(1, -1 - 0.05 * v200(v204 / 12), -0.01) * ANGLES(RAD(0), RAD(90), RAD(0)) * ANGLES(RAD(-4), RAD(0), RAD(15)), 0.5 / Animation_Speed)
                _RightHip = LeftHip
                _Clerp = Clerp
                C0 = LeftHip.C0
                v224 = CF
                v200 = COS
                v205 = n1
                _RightHip.C0 = _Clerp(C0, v224(-1, -1 - 0.05 * v200(v205 / 12), -0.01) * ANGLES(RAD(0), RAD(-90), RAD(0)) * ANGLES(RAD(-4), RAD(0), RAD(0)), 0.5 / Animation_Speed)
            end

            unanchor()
            Humanoid.MaxHealth = "inf"
            Humanoid.Health = "inf"

            if v14 == false then
                Disable_Jump = false
                Humanoid.WalkSpeed = 25
            elseif v14 == true then
                Disable_Jump = true
                Humanoid.WalkSpeed = 0
            end

            v12.SoundId = "rbxassetid://" .. 4788658709
            v12.Looped = true
            v12.Pitch = 1
            v12.Volume = 6
            v12.Playing = true
            v12.EmitterSize = 35

            if v12.Parent == RootPart then
                if FIXING == false then
                    TIMESTAMP = v12.TimePosition
                else
                    FIXING = false
                end
            else
                print("Fixing music")
                v12 = IT("Sound", RootPart)
                v12.SoundId = "rbxassetid://" .. 4788658709
                v12.Looped = true
                v12.Pitch = 1
                v12.Volume = 6
                v12.Playing = true
                v12.EmitterSize = 25
                v12.TimePosition = TIMESTAMP
                FIXING = true
            end

            continue
        end
    end

    if y < -1 then
        v206 = v33 == nil

        if v206 then
            v10 = "Fall"

            if v11 == false then
                _RightHip = RootJoint
                _Clerp = Clerp
                C0 = RootJoint.C0
                v224 = CF
                v199 = COS
                v207 = n1
                v221 = v6 * v224(0, 0, 0 + 0.05 * v199(v207 / 12))
                v224 = ANGLES
                _ANGLES = RAD(-8)
                _RAD2 = RAD(0)
                _RAD = RAD
                v200 = SIN
                v208 = n1
                _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(8 * v200(v208 / 8))), 0.5 / Animation_Speed)
                _RightHip = Neck
                _Clerp = Clerp
                C0 = Neck.C0
                v221 = v7 * CF(0, 0, 0)
                v224 = ANGLES
                _ANGLES = RAD(15)
                _RAD2 = RAD(0)
                _RAD = RAD
                v200 = SIN
                v209 = n1
                _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(8 * v200(v209 / 8))), 0.5 / Animation_Speed)
                RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(45)) * v8, 0.5 / Animation_Speed)
                LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.5, 0) * ANGLES(RAD(0), RAD(0), RAD(-45)) * v9, 0.5 / Animation_Speed)
                _RightHip = RightHip
                _Clerp = Clerp
                C0 = RightHip.C0
                v224 = CF
                v200 = COS
                v210 = n1
                _RightHip.C0 = _Clerp(C0, v224(1, -1 - 0.05 * v200(v210 / 12), -0.01) * ANGLES(RAD(0), RAD(90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(15)), 0.5 / Animation_Speed)
                _RightHip = LeftHip
                _Clerp = Clerp
                C0 = LeftHip.C0
                v224 = CF
                v200 = COS
                v211 = n1
                _RightHip.C0 = _Clerp(C0, v224(-1, -1 - 0.05 * v200(v211 / 12), -0.01) * ANGLES(RAD(0), RAD(-90), RAD(0)) * ANGLES(RAD(-8), RAD(0), RAD(0)), 0.5 / Animation_Speed)
            end

            unanchor()
            Humanoid.MaxHealth = "inf"
            Humanoid.Health = "inf"

            if v14 == false then
                Disable_Jump = false
                Humanoid.WalkSpeed = 25
            elseif v14 == true then
                Disable_Jump = true
                Humanoid.WalkSpeed = 0
            end

            v12.SoundId = "rbxassetid://" .. 4788658709
            v12.Looped = true
            v12.Pitch = 1
            v12.Volume = 6
            v12.Playing = true
            v12.EmitterSize = 35

            if v12.Parent == RootPart then
                if FIXING == false then
                    TIMESTAMP = v12.TimePosition
                else
                    FIXING = false
                end
            else
                print("Fixing music")
                v12 = IT("Sound", RootPart)
                v12.SoundId = "rbxassetid://" .. 4788658709
                v12.Looped = true
                v12.Pitch = 1
                v12.Volume = 6
                v12.Playing = true
                v12.EmitterSize = 25
                v12.TimePosition = TIMESTAMP
                FIXING = true
            end

            continue
        end
    end

    if magnitude < 1 then
        v212 = v33 == nil

        if not v212 then
            v10 = "Idle"

            if v11 == false then
                _RightHip = RootJoint
                _Clerp = Clerp
                C0 = RootJoint.C0
                v224 = CF
                v199 = SIN
                v213 = n1
                _RightHip.C0 = _Clerp(C0, v6 * v224(0, 0, 0 - 0.1 * v199(v213 / 25)) * ANGLES(RAD(0), RAD(0), RAD(25)), 0.15 / Animation_Speed)
                _RightHip = Neck
                _Clerp = Clerp
                C0 = Neck.C0
                v221 = v7 * CF(0, 0, 0)
                v224 = ANGLES
                _ANGLES = RAD(0)
                _RAD2 = RAD(8 * SIN(n1 / 26))
                _RAD = RAD
                _SIN2 = SIN
                v215 = n1
                _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(-25 - 8.5 * _SIN2(v215 / 25))), 0.15 / Animation_Speed)
                _RightHip = RightShoulder
                _Clerp = Clerp
                C0 = RightShoulder.C0
                v224 = CF(1.5, 0.5, 0)
                _ANGLES = ANGLES
                _RAD2 = RAD(15 - 1 * SIN(n1 / 26))
                _RAD = RAD(-10)
                _SIN = RAD
                _SIN3 = SIN
                v217 = n1
                _RightHip.C0 = _Clerp(C0, v224 * _ANGLES(_RAD2, _RAD, _SIN(6 + 8.5 * _SIN3(v217 / 25))) * v8, 0.15 / Animation_Speed)
                LeftShoulder.C0 = Clerp(LeftShoulder.C0, CF(-1.5, 0.4, -0) * ANGLES(RAD(0), RAD(0), RAD(-20)) * v9, 0.15 / Animation_Speed)
                _RightHip = RightHip
                _Clerp = Clerp
                C0 = RightHip.C0
                v224 = CF
                v200 = SIN
                v218 = n1
                _RightHip.C0 = _Clerp(C0, v224(1, -1 + 0.1 * v200(v218 / 25), -0.01) * ANGLES(RAD(0), RAD(70), RAD(0)) * ANGLES(RAD(-2), RAD(0), RAD(0)), 0.15 / Animation_Speed)
                _RightHip = LeftHip
                _Clerp = Clerp
                C0 = LeftHip.C0
                v224 = CF
                v200 = SIN
                v219 = n1
                _RightHip.C0 = _Clerp(C0, v224(-1, -1 + 0.1 * v200(v219 / 25), -0.01) * ANGLES(RAD(0), RAD(-85), RAD(0)) * ANGLES(RAD(-2), RAD(0), RAD(0)), 0.15 / Animation_Speed)
            end

            unanchor()
            Humanoid.MaxHealth = "inf"
            Humanoid.Health = "inf"

            if v14 == false then
                Disable_Jump = false
                Humanoid.WalkSpeed = 25
            elseif v14 == true then
                Disable_Jump = true
                Humanoid.WalkSpeed = 0
            end

            v12.SoundId = "rbxassetid://" .. 4788658709
            v12.Looped = true
            v12.Pitch = 1
            v12.Volume = 6
            v12.Playing = true
            v12.EmitterSize = 35

            if v12.Parent == RootPart then
                if FIXING == false then
                    TIMESTAMP = v12.TimePosition
                else
                    FIXING = false
                end
            else
                print("Fixing music")
                v12 = IT("Sound", RootPart)
                v12.SoundId = "rbxassetid://" .. 4788658709
                v12.Looped = true
                v12.Pitch = 1
                v12.Volume = 6
                v12.Playing = true
                v12.EmitterSize = 25
                v12.TimePosition = TIMESTAMP
                FIXING = true
            end

            continue
        end
    end

    if magnitude > 1 and v33 ~= nil then
        v10 = "Walk"

        if v11 == false then
            _RightHip = RootJoint
            _Clerp = Clerp
            C0 = RootJoint.C0
            v221 = v6 * CF(0, 0.3, 0)
            v224 = ANGLES
            _ANGLES = RAD(16)
            _RAD2 = RAD(0)
            _RAD = RAD
            v200 = COS
            v220 = n1
            _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(15 * v200(v220 / v198))), 0.15 / Animation_Speed)
            _RightHip = Neck
            _Clerp = Clerp
            C0 = Neck.C0
            v221 = v7 * CF(0, 0, 0)
            v224 = ANGLES
            _ANGLES = RAD(-16 - 8.5 * SIN(n1 / v198))
            _RAD2 = RAD(0)
            _RAD = RAD
            v200 = COS
            v223 = n1
            _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2, _RAD(-10 * v200(v223 / v198))), 0.15 / Animation_Speed)
            RightShoulder.C0 = Clerp(RightShoulder.C0, CF(1.5, 0.5, 0) * ANGLES(RAD(165), RAD(-10), RAD(6)) * v8, 0.15 / Animation_Speed)
            _RightHip = LeftShoulder
            _Clerp = Clerp
            C0 = LeftShoulder.C0
            v224 = CF(-1.5, 0.5, 0)
            _ANGLES = ANGLES
            _RAD2 = RAD(-(8 + v197 * 1.25) * COS(n1 / v198))
            _RAD = RAD(0)
            _SIN = RAD
            v199 = COS
            v226 = n1
            _RightHip.C0 = _Clerp(C0, v224 * _ANGLES(_RAD2, _RAD, _SIN(-22 * v199(v226 / v198))) * v9, 1 / Animation_Speed)
            _RightHip = RightHip
            _Clerp = Clerp
            C0 = RightHip.C0
            v224 = CF(1, -1, 0)
            _ANGLES = ANGLES
            _RAD2 = RAD(0)
            _RAD = RAD
            _SIN2 = COS
            v227 = n1
            v221 = v224 * _ANGLES(_RAD2, _RAD(86 - 35 * _SIN2(v227 / v198)), RAD(0))
            v224 = ANGLES
            _ANGLES = RAD(0)
            _RAD2 = RAD
            _COS = COS
            v228 = n1
            _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2(10 * _COS(v228 / v198)), RAD(0)), 0.15 / Animation_Speed)
            _RightHip = LeftHip
            _Clerp = Clerp
            C0 = LeftHip.C0
            v224 = CF(-1, -1, 0)
            _ANGLES = ANGLES
            _RAD2 = RAD(0)
            _RAD = RAD
            _SIN2 = COS
            v229 = n1
            v221 = v224 * _ANGLES(_RAD2, _RAD(-86 - 35 * _SIN2(v229 / v198)), RAD(0))
            v224 = ANGLES
            _ANGLES = RAD(0)
            _RAD2 = RAD
            _COS = COS
            v230 = n1
            _RightHip.C0 = _Clerp(C0, v221 * v224(_ANGLES, _RAD2(10 * _COS(v230 / v198)), RAD(0)), 0.15 / Animation_Speed)
        end
    end

    unanchor()
    Humanoid.MaxHealth = "inf"
    Humanoid.Health = "inf"

    if v14 == false then
        Disable_Jump = false
        Humanoid.WalkSpeed = 25
    elseif v14 == true then
        Disable_Jump = true
        Humanoid.WalkSpeed = 0
    end

    v12.SoundId = "rbxassetid://" .. 4788658709
    v12.Looped = true
    v12.Pitch = 1
    v12.Volume = 6
    v12.Playing = true
    v12.EmitterSize = 35

    if v12.Parent == RootPart then
        if FIXING == false then
            TIMESTAMP = v12.TimePosition
        else
            FIXING = false
        end
    else
        print("Fixing music")
        v12 = IT("Sound", RootPart)
        v12.SoundId = "rbxassetid://" .. 4788658709
        v12.Looped = true
        v12.Pitch = 1
        v12.Volume = 6
        v12.Playing = true
        v12.EmitterSize = 25
        v12.TimePosition = TIMESTAMP
        FIXING = true
    end
end
