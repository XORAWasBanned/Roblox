-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.e7
-- https://lua.expert

local function printBanner() -- line: 1
    local t1 = {
        "  ██████╗██████╗██████╗  ████████╗████████╗██╗     ██╗████████╗",
        "██╔═════╝╚═██╔═╝██╔═══██╗██╔═════╝██╔═════╝╚═██╗ ██╔═╝██╔═════╝",
        "╚═████╗    ██║  ██║   ██║██████╗  ██████╗    ╚═██╔═╝  ██████╗  ",
        "  ╚═══██╗  ██║  ██║   ██║██╔═══╝  ██╔═══╝      ██║    ██╔═══╝  ",
        "██████╔═╝██████╗██████╔═╝████████╗████████╗    ██║    ████████╗",
        "╚═════╝  ╚═════╝╚═════╝  ╚═══════╝╚═══════╝    ╚═╝    ╚═══════╝"
    }

    for v1, v2 in ipairs(t1) do
        t1[v1] = string.gsub(v2, " ", "  ")
    end

    print("\n" .. table.concat(t1, "\n") .. "\n\n[+] This game is protected by Sideeye Anti-Cheat\n[+] All systems operational.\n")
end

printBanner()

local Parent = script.Parent
local _zB1 = Parent:FindFirstChild("_zB1")

local function ensureBridge() -- line: 19
    -- upvalues: Parent (copy), _zB1 (ref)
    if _zB1 and _zB1.Parent then
        return _zB1
    end

    _zB1 = Instance.new("BindableEvent")
    _zB1.Name = "_zB1"
    _zB1.Parent = Parent

    return _zB1
end

if not (_zB1 and _zB1.Parent) then
    _zB1 = Instance.new("BindableEvent")
    _zB1.Name = "_zB1"
    _zB1.Parent = Parent
end

local Stats = game:GetService("Stats")
local v3 = Parent:WaitForChild("Shared", 15)
local v4 = Parent:WaitForChild("Modules", 15)

if not v3 or not v4 then
    return
end

local u5 = require(v3:WaitForChild("u5"))
local m8 = require(v4:WaitForChild("m8"))
local a6 = require(v4:WaitForChild("a6"))
local c3 = require(v4:WaitForChild("c3"))
local b6 = require(v4:WaitForChild("b6"))
local k8 = require(v4:WaitForChild("k8"))
local l2 = require(v4:WaitForChild("l2"))

local function report(p1, p2, p3, p4) -- line: 42
    -- upvalues: m8 (copy)
    m8.report(p1, p2, p3, p4)
end

local t2 = {}
local t3 = {}
local t4 = {}
local t5 = {}
local v5 = Random.new()

_zB1.Event:Connect(function(p5, p6, p7, p8) -- line: 52
    -- upvalues: u5 (copy), m8 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy)
    if p5 ~= u5.DONE then
        m8.report(p5, p6, p7, p8)

        return
    end

    local v6 = t4[p6]

    if v6 and p7 == u5.mix(v6, p6, u5.SALT.DONE) then
        t2[p6] = os.clock()

        if p8 ~= "busy" then
            t3[p6] = os.clock()
        end

        t4[p6] = nil
        t5[p6] = nil
    end
end)

if not m8.init() then
    return
end

local v7 = m8.config(60)

if not v7 or v7.Enabled == false then
    return
end

local Detections = v7.Detections

m8.Trap.configure(v7)
a6.watch(report, v7)
c3.start(report, v7, m8)
l2.start(report, v7, m8)
b6.start(report, v7, m8)
task.spawn(function() -- line: 86
    -- upvalues: u5 (copy), m8 (copy), v7 (copy), Detections (copy)
    local ThreadGuard = Detections.ThreadGuard
    local v8 = ThreadGuard and ThreadGuard.StaleAfter or 45

    while true do
        local heartbeat = m8.heartbeat
        local staleMask = u5.staleMask

        pcall(heartbeat, staleMask(v8))
        task.wait(v7.HeartbeatInterval or 5)
    end
end)

local t6 = {}
local v9 = Parent:WaitForChild("Actors", 10)

if v9 then
    for _, child in ipairs(v9:GetChildren()) do
        if child:IsA("Actor") then
            t6[#t6 + 1] = child
        end
    end
end

table.sort(t6, function(p9, p10) -- line: 104
    return p9.Name < p10.Name
end)

local MemorySpike, SaveInstance = Detections.MemorySpike, Detections.SaveInstance
local v10, v11

if SaveInstance then
    if SaveInstance.AltTabEnabled == true then
        v11 = false
    elseif SaveInstance.AltTabEnabled == nil then
        local Enabled = SaveInstance.Enabled

        if Enabled then
            v11 = false
        else
            v10 = Enabled
            v11 = true
        end
    else
        v10 = false
        v11 = true
    end
else
    v10 = SaveInstance
    v11 = true
end

if not v11 then
    v10 = SaveInstance.AltTabPunish ~= false and SaveInstance.AltTabInstanceDelta and SaveInstance.AltTabInstanceDelta > 0
end

if (not MemorySpike or not MemorySpike.Enabled) and not v10 then
    task.spawn(function() -- line: 196
        -- upvalues: u5 (copy)
        while true do
            u5.beat(7)
            task.wait(5)
        end
    end)
else
    local spawn = task.spawn
    local v12 = v10

    spawn(function() -- line: 112
        -- upvalues: Stats (copy), u5 (copy), m8 (copy), t4 (copy), t5 (copy), v5 (copy), v7 (copy), t6 (copy), MemorySpike (copy), SaveInstance (copy), v12 (copy)
        local function v13() -- line: 113
            -- upvalues: Stats (copy)
            return Stats.InstanceCount
        end

        local ok, result = pcall(v13)

        if not ok then
            return
        end

        local function v14() -- line: 119
            -- upvalues: Stats (copy)
            return Stats:GetTotalMemoryUsageMb()
        end

        local ok2, result2 = pcall(v14)
        local v15 = true
        local elapsed = os.clock()

        if v12 then
            local GetService = game.GetService
            local _game = game
            local UserInputService, UserInputService2 = pcall(GetService, _game, "UserInputService")

            if UserInputService and UserInputService2 then
                local function v16() -- line: 128
                    -- upvalues: v15 (ref), elapsed (ref), UserInputService2 (copy)
                    UserInputService2.WindowFocused:Connect(function() -- line: 129
                        -- upvalues: v15 (ref), elapsed (ref)
                        v15 = true
                        elapsed = os.clock()
                    end)
                    UserInputService2.WindowFocusReleased:Connect(function() -- line: 133
                        -- upvalues: v15 (ref), elapsed (ref)
                        v15 = false
                        elapsed = os.clock()
                    end)
                end

                pcall(v16)
            end
        end

        local v17 = MemorySpike and MemorySpike.SampleInterval or 1
        local n1 = 0

        while true do
            task.wait(v17)
            u5.beat(7)

            local function v18() -- line: 145
                -- upvalues: Stats (copy)
                return Stats.InstanceCount
            end

            local ok, result3 = pcall(v18)
            local v19, ok3, result4, SPIKE, result5

            if not ok then
                result5 = result2

                if ok2 and MemorySpike and MemorySpike.Enabled then
                    v19 = function() -- line: 183
                        -- upvalues: Stats (copy)
                        return Stats:GetTotalMemoryUsageMb()
                    end

                    ok3, result4 = pcall(v19)

                    if ok3 then
                        result5 = result4

                        if result4 - result2 >= MemorySpike.MemorySpikeMB and MemorySpike.ReportMemorySpike then
                            SPIKE = u5.CODES.SPIKE
                            m8.report(SPIKE, 2, nil, nil)
                        end
                    end
                end

                result2 = result5
                continue
            end

            local v20 = result3 - result
            local SPIKE2, v21, v22, v23

            if v12 and not v15 and os.clock() - elapsed > (SaveInstance.FocusGrace or 2) then
                if SaveInstance.AltTabInstanceDelta * 2.5 <= v20 then
                    local SPIKE = u5.CODES.SPIKE
                    local v25 = tostring((math.min(v20, 9999999)))

                    m8.report(SPIKE, 3, v25, "ALTTAB")
                elseif SaveInstance.AltTabInstanceDelta <= v20 then
                    altTabSpikes = (altTabSpikes or 0) + 1

                    if altTabSpikes >= 3 then
                        local SPIKE = u5.CODES.SPIKE
                        local v27 = tostring((math.min(v20, 9999999)))

                        m8.report(SPIKE, 3, v27, "ALTTAB")
                        altTabSpikes = 0
                    end
                else
                    altTabSpikes = math.max(0, (altTabSpikes or 0) - 1)
                end

                v21 = n1

                if MemorySpike and MemorySpike.Enabled and MemorySpike.InstanceSpikeDelta <= v20 then
                    if MemorySpike.ReportInstanceSpike then
                        SPIKE2 = u5.CODES.SPIKE
                        m8.report(SPIKE2, 1, nil, nil)
                    end

                    if os.clock() - n1 >= MemorySpike.DeepScanCooldown and t6[2] then
                        v21 = os.clock()

                        if not t4[2] then
                            t4[2] = v5:NextInteger(1, 2147483646)
                            t5[2] = os.clock()
                            v22 = t6[2]
                            v23 = ("PreloadAsync_UnifiedScan[InstanceSpike_Delta_%d]"):format(v20)
                            v22:SendMessage("scan", 2, true, v7, v23, t4[2])
                        end
                    end
                end

                result5 = result2

                if ok2 and MemorySpike and MemorySpike.Enabled then
                    v19 = function() -- line: 183
                        -- upvalues: Stats (copy)
                        return Stats:GetTotalMemoryUsageMb()
                    end

                    ok3, result4 = pcall(v19)

                    if ok3 then
                        result5 = result4

                        if result4 - result2 >= MemorySpike.MemorySpikeMB and MemorySpike.ReportMemorySpike then
                            SPIKE = u5.CODES.SPIKE
                            m8.report(SPIKE, 2, nil, nil)
                        end
                    end
                end

                n1 = v21
                result = result3
                result2 = result5
                continue
            end

            if SaveInstance and SaveInstance.Enabled and (SaveInstance.AltTabInstanceDelta or 1500) * 1.5 <= v20 then
                local SPIKE3 = u5.CODES.SPIKE
                local v30 = tostring((math.min(v20, 9999999)))

                m8.report(SPIKE3, 4, v30, "SAVEDUMP")
                v21 = n1

                if MemorySpike and MemorySpike.Enabled and MemorySpike.InstanceSpikeDelta <= v20 then
                    if MemorySpike.ReportInstanceSpike then
                        SPIKE2 = u5.CODES.SPIKE
                        m8.report(SPIKE2, 1, nil, nil)
                    end

                    if os.clock() - n1 >= MemorySpike.DeepScanCooldown and t6[2] then
                        v21 = os.clock()

                        if not t4[2] then
                            t4[2] = v5:NextInteger(1, 2147483646)
                            t5[2] = os.clock()
                            v22 = t6[2]
                            v23 = ("PreloadAsync_UnifiedScan[InstanceSpike_Delta_%d]"):format(v20)
                            v22:SendMessage("scan", 2, true, v7, v23, t4[2])
                        end
                    end
                end

                result5 = result2

                if ok2 and MemorySpike and MemorySpike.Enabled then
                    v19 = function() -- line: 183
                        -- upvalues: Stats (copy)
                        return Stats:GetTotalMemoryUsageMb()
                    end

                    ok3, result4 = pcall(v19)

                    if ok3 then
                        result5 = result4

                        if result4 - result2 >= MemorySpike.MemorySpikeMB and MemorySpike.ReportMemorySpike then
                            SPIKE = u5.CODES.SPIKE
                            m8.report(SPIKE, 2, nil, nil)
                        end
                    end
                end

                n1 = v21
                result = result3
                result2 = result5
                continue
            end

            altTabSpikes = 0
            v21 = n1

            if MemorySpike and MemorySpike.Enabled and MemorySpike.InstanceSpikeDelta <= v20 then
                if MemorySpike.ReportInstanceSpike then
                    SPIKE2 = u5.CODES.SPIKE
                    m8.report(SPIKE2, 1, nil, nil)
                end

                if os.clock() - n1 >= MemorySpike.DeepScanCooldown and t6[2] then
                    v21 = os.clock()

                    if not t4[2] then
                        t4[2] = v5:NextInteger(1, 2147483646)
                        t5[2] = os.clock()
                        v22 = t6[2]
                        v23 = ("PreloadAsync_UnifiedScan[InstanceSpike_Delta_%d]"):format(v20)
                        v22:SendMessage("scan", 2, true, v7, v23, t4[2])
                    end
                end
            end

            result5 = result2

            if ok2 and MemorySpike and MemorySpike.Enabled then
                v19 = function() -- line: 183
                    -- upvalues: Stats (copy)
                    return Stats:GetTotalMemoryUsageMb()
                end

                ok3, result4 = pcall(v19)

                if ok3 then
                    result5 = result4

                    if result4 - result2 >= MemorySpike.MemorySpikeMB and MemorySpike.ReportMemorySpike then
                        SPIKE = u5.CODES.SPIKE
                        m8.report(SPIKE, 2, nil, nil)
                    end
                end
            end

            result2 = result5
            n1 = v21
            result = result3
        end
    end)
end

task.wait(v7.StartupDelay or 3)

local ThreadGuard = Detections.ThreadGuard
local ActorTimeout = ThreadGuard and ThreadGuard.ActorTimeout or 90
local v32 = math.max((v7.ScanInterval or 6) * 4, 8)
local elapsed = os.clock()
local Actors = Parent:FindFirstChild("Actors")
local t7 = {}

for v33, v34 in ipairs(t6) do
    t7[v33] = v34:FindFirstChildWhichIsA("BaseScript")
end

local function tampered(p11, p12) -- line: 215
    -- upvalues: Parent (copy), Actors (copy), t7 (copy)
    local function v35() -- line: 216
        -- upvalues: p11 (copy), p12 (copy), Parent (copy), Actors (copy), t7 (copy)
        local v36 = t7[p11]
        local v37

        if p12.Parent == Actors and Actors.Parent == Parent then
            v37 = not v36

            if not v37 then
                v37 = v36.Parent ~= p12 or v36.Disabled
            end
        else
            v37 = true
        end

        return v37
    end

    local ok, result = pcall(v35)

    return not ok or result
end

local t8 = {}

local function fallbackScan(p13) -- line: 225
    -- upvalues: m8 (copy), a6 (copy), k8 (copy), l2 (copy), v7 (copy), t8 (copy)
    if t8[p13] then
        return
    end

    t8[p13] = true
    task.spawn(function() -- line: 230
        -- upvalues: p13 (copy), m8 (copy), a6 (copy), k8 (copy), l2 (copy), v7 (copy), t8 (copy)
        local t9 = {}

        local function v38() -- line: 232
            -- upvalues: t9 (copy), p13 (copy), a6 (copy), k8 (copy), l2 (copy), v7 (copy)
            if p13 == 1 then
                k8.scan(t9, v7)
            elseif p13 == 2 then
                local v39 = l2.scanGui(t9, v7)

                l2.scanCache(t9, v7)
                l2.unified(v39, t9, v7, "PreloadAsync_UnifiedScan[Fallback]")
            elseif p13 == 3 then
                a6.scan(t9, v7)
            end
        end

        pcall(v38)

        for _, v40 in ipairs(t9) do
            local v41 = v40[1]
            local v42 = v40[2]
            local v43 = v40[3]
            local v44 = v40[4]

            m8.report(v41, v42, v43, v44)
        end

        t8[p13] = false
    end)
end

while true do
    u5.beat(1)

    local elapsed2 = os.clock()

    for v45, v46 in ipairs(t6) do
        if t4[v45] and ActorTimeout < elapsed2 - (t5[v45] or elapsed) then
            t4[v45] = nil
            t5[v45] = nil
        end

        local v47

        if t4[v45] then
            v47 = true
        else
            t4[v45] = v5:NextInteger(1, 2147483646)
            t5[v45] = elapsed2

            local SendMessage = v46.SendMessage
            local v48 = t4[v45]

            v47 = pcall(SendMessage, v46, "scan", v45, false, v7, "PreloadAsync_UnifiedScan[PlayerGui]", v48)
        end

        if ThreadGuard and ThreadGuard.Enabled then
            local function v49() -- line: 216
                -- upvalues: Parent (copy), Actors (copy), t7 (copy), v45 (copy), v46 (copy)
                local v50 = t7[v45]
                local v51

                if v46.Parent == Actors and Actors.Parent == Parent then
                    v51 = not v50

                    if not v51 then
                        v51 = v50.Parent ~= v46 or v50.Disabled
                    end
                else
                    v51 = true
                end

                return v51
            end

            local ok, result = pcall(v49)

            if not ok or result then
                local GUARD = u5.CODES.GUARD
                local v52 = 800 + v45

                m8.report(GUARD, v52, nil, nil)
            elseif (not v47 or ActorTimeout < elapsed2 - (t2[v45] or elapsed) or v32 < elapsed2 - (t3[v45] or elapsed)) and not t8[v45] then
                t8[v45] = true
                task.spawn(function() -- line: 230
                    -- upvalues: m8 (copy), a6 (copy), k8 (copy), l2 (copy), v7 (copy), t8 (copy), v45 (copy)
                    local t10 = {}

                    local function v53() -- line: 232
                        -- upvalues: a6 (copy), k8 (copy), l2 (copy), v7 (copy), v45 (copy), t10 (copy)
                        if v45 == 1 then
                            k8.scan(t10, v7)
                        elseif v45 == 2 then
                            local v54 = l2.scanGui(t10, v7)

                            l2.scanCache(t10, v7)
                            l2.unified(v54, t10, v7, "PreloadAsync_UnifiedScan[Fallback]")
                        elseif v45 == 3 then
                            a6.scan(t10, v7)
                        end
                    end

                    pcall(v53)

                    for _, v55 in ipairs(t10) do
                        local v56 = v55[1]
                        local v57 = v55[2]
                        local v58 = v55[3]
                        local v59 = v55[4]

                        m8.report(v56, v57, v58, v59)
                    end

                    t8[v45] = false
                end)
            end
        elseif (not v47 or ActorTimeout < elapsed2 - (t2[v45] or elapsed) or v32 < elapsed2 - (t3[v45] or elapsed)) and not t8[v45] then
            t8[v45] = true
            task.spawn(function() -- line: 230
                -- upvalues: m8 (copy), a6 (copy), k8 (copy), l2 (copy), v7 (copy), t8 (copy), v45 (copy)
                local t11 = {}

                local function v60() -- line: 232
                    -- upvalues: a6 (copy), k8 (copy), l2 (copy), v7 (copy), v45 (copy), t11 (copy)
                    if v45 == 1 then
                        k8.scan(t11, v7)
                    elseif v45 == 2 then
                        local v61 = l2.scanGui(t11, v7)

                        l2.scanCache(t11, v7)
                        l2.unified(v61, t11, v7, "PreloadAsync_UnifiedScan[Fallback]")
                    elseif v45 == 3 then
                        a6.scan(t11, v7)
                    end
                end

                pcall(v60)

                for _, v62 in ipairs(t11) do
                    local v63 = v62[1]
                    local v64 = v62[2]
                    local v65 = v62[3]
                    local v66 = v62[4]

                    m8.report(v63, v64, v65, v66)
                end

                t8[v45] = false
            end)
        end
    end

    task.wait(v7.ScanInterval or 6)
end
