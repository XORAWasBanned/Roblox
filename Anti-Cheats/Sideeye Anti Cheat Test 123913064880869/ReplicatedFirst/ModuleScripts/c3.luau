-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.c3
-- https://lua.expert

local ContentProvider = game:GetService("ContentProvider")
local ScriptContext = game:GetService("ScriptContext")
local LogService = game:GetService("LogService")
local Players = game:GetService("Players")
local Stats = game:GetService("Stats")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TextChatService = game:GetService("TextChatService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local u5 = require(script.Parent.Parent.Shared.u5)
local t1 = {}
local GetService = game.GetService
local _game = game
local CoreGui, CoreGui2 = pcall(GetService, _game, "CoreGui")
local CoreGui3 = CoreGui2

if not CoreGui then
    CoreGui3 = nil
end

local v1 = Random.new()

local function hex(p1) -- line: 25
    -- upvalues: v1 (copy)
    local v2 = table.create(p1)

    for i = 1, p1 do
        local v3 = v1:NextInteger(1, 16)

        v2[i] = string.sub("0123456789ABCDEF", v3, v3)
    end

    return table.concat(v2)
end

local RemoteEvent = Instance.new("RemoteEvent")
local RemoteFunction = Instance.new("RemoteFunction")
local t2 = {
    ["game.GetService"] = function() -- line: 38
        return game.GetService
    end,
    ["game.FindService"] = function() -- line: 41
        return game.FindService
    end,
    ["game.FindFirstChild"] = function() -- line: 44
        return game.FindFirstChild
    end,
    ["game.IsA"] = function() -- line: 47
        return game.IsA
    end,
    ["Instance.new"] = function() -- line: 50
        return Instance.new
    end,
    ["RemoteEvent.FireServer"] = function() -- line: 53
        -- upvalues: RemoteEvent (copy)
        return RemoteEvent.FireServer
    end,
    ["RemoteFunction.InvokeServer"] = function() -- line: 56
        -- upvalues: RemoteFunction (copy)
        return RemoteFunction.InvokeServer
    end,
    ["task.spawn"] = function() -- line: 59
        return task.spawn
    end,
    ["task.defer"] = function() -- line: 62
        return task.defer
    end,
    ["task.wait"] = function() -- line: 65
        return task.wait
    end,
    ["task.delay"] = function() -- line: 68
        return task.delay
    end,
    ["coroutine.wrap"] = function() -- line: 71
        return coroutine.wrap
    end,
    ["coroutine.create"] = function() -- line: 74
        return coroutine.create
    end,
    ["game.Destroy"] = function() -- line: 77
        return game.Destroy
    end,
    ["game.GetChildren"] = function() -- line: 80
        return game.GetChildren
    end,
    ["game.GetDescendants"] = function() -- line: 83
        return game.GetDescendants
    end,
    ["game.FindFirstChildOfClass"] = function() -- line: 86
        return game.FindFirstChildOfClass
    end,
    ["game.WaitForChild"] = function() -- line: 89
        return game.WaitForChild
    end,
    ["game.GetPropertyChangedSignal"] = function() -- line: 92
        return game.GetPropertyChangedSignal
    end,
    ["debug.traceback"] = function() -- line: 95
        return debug.traceback
    end,
    ["LogService.GetLogHistory"] = function() -- line: 98
        -- upvalues: LogService (copy)
        return LogService.GetLogHistory
    end,
    ["Players.GetPlayers"] = function() -- line: 101
        -- upvalues: Players (copy)
        return Players.GetPlayers
    end,
    ["Stats.GetTotalMemoryUsageMb"] = function() -- line: 104
        -- upvalues: Stats (copy)
        return Stats.GetTotalMemoryUsageMb
    end,
    ["StarterGui.GetCore"] = function() -- line: 107
        -- upvalues: StarterGui (copy)
        return StarterGui.GetCore
    end,
    ["StarterGui.SetCore"] = function() -- line: 110
        -- upvalues: StarterGui (copy)
        return StarterGui.SetCore
    end
}
local t3 = {
    function() -- line: 116
        return game.SideeyeProbe
    end,
    function() -- line: 119
        return game:SideeyeProbe()
    end,
    function() -- line: 122
        game.SideeyeProbe = 1
    end
}
local t4 = {
    function() -- line: 128
        return game.Name
    end,
    function() -- line: 131
        return game:FindFirstChild("Workspace")
    end,
    function() -- line: 134
        -- upvalues: RemoteEvent (copy)
        RemoteEvent.Name = RemoteEvent.Name
    end
}

local function getMetamethod(p2) -- line: 139
    local v4

    local function v5() -- line: 141
        -- upvalues: v4 (ref)
        v4 = debug.info(2, "f")
    end

    xpcall(p2, v5)

    return v4
end

local function isSyncCall(p3) -- line: 147
    local v6 = coroutine.create(p3)

    return coroutine.resume(v6) and coroutine.status(v6) == "dead"
end

local function findMaxWrapDepth(p4) -- line: 153
    for i = 45, 65 do
        local v7 = p4

        for _ = 1, i do
            v7 = coroutine.wrap(v7)
        end

        local ok, result = pcall(v7)

        if not ok and type(result) == "string" and string.find(string.lower(result), "stack overflow", 1, true) then
            return i - 1
        end
    end

    return -1
end

local function isWrapOverflow(p5, p6) -- line: 167
    if type(p5) ~= "function" or p6 < 40 then
        return false
    end

    local v8 = p5

    for _ = 1, p6 do
        v8 = coroutine.wrap(v8)
    end

    local ok, result = pcall(v8)

    return not ok and type(result) == "string" and string.find(string.lower(result), "stack overflow", 1, true) ~= nil
end

local function isTostringHooked(p7, p8) -- line: 179
    if type(p7) ~= "function" then
        return false
    end

    local v9 = false
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 185
            -- upvalues: v9 (ref)
            v9 = true

            return ""
        end
    })

    if p8 then
        local function v11() -- line: 191
            -- upvalues: p7 (copy), self (copy)
            game:GetFullName()
            p7(self, self, self)
        end

        pcall(v11)
    else
        pcall(p7, self, self, self)
    end

    return v9
end

local t7 = {
    pcall = pcall,
    xpcall = xpcall,
    error = error,
    assert = assert,
    rawget = rawget,
    rawset = rawset,
    rawequal = rawequal,
    tostring = tostring,
    tonumber = tonumber,
    type = type,
    typeof = typeof,
    select = select,
    setmetatable = setmetatable,
    getmetatable = getmetatable,
    next = next,
    pairs = pairs,
    ipairs = ipairs,
    require = require,
    getfenv = getfenv,
    setfenv = setfenv,
    newproxy = newproxy,
    gcinfo = gcinfo,
    collectgarbage = collectgarbage,
    unpack = unpack,
    print = print,
    warn = warn
}

local function isNative(p9) -- line: 211
    if type(p9) ~= "function" then
        return false
    end

    local info = debug.info
    local sl, sl2, sl3 = pcall(info, p9, "sl")

    if sl and type(sl2) == "string" then
        if sl2 ~= "[C]" then
            return false
        end

        if sl3 == nil then
            return true
        end

        return sl3 <= 0
    end

    return false
end

local function currentGlobal(p10) -- line: 222
    -- upvalues: t7 (copy)
    local _getfenv = getfenv
    local ok, result = pcall(_getfenv, 0)

    if ok and type(result) == "table" then
        local function v12() -- line: 225
            -- upvalues: p10 (copy), result (copy)
            return result[p10]
        end

        local ok, result2 = pcall(v12)

        if ok and result2 ~= nil then
            return result2
        end
    end

    return t7[p10]
end

local v24 = (function() -- snapshot | line: 235
    -- upvalues: ContentProvider (copy), u5 (copy), t2 (copy), t3 (copy), getMetamethod (copy), currentGlobal (copy)
    local t8 = {
        globals = {},
        natives = {},
        metaFns = {},
        strFns = {},
        strKeys = {},
        dbgKeys = {}
    }

    for v13, v14 in ipairs(u5.GLOBALS) do
        t8.globals[v13] = currentGlobal(v14)
    end

    for v15, v16 in ipairs(u5.NATIVES) do
        local v17 = t2[v16]
        local ok, result = pcall(v17)

        if ok then
            t8.natives[v15] = result
        end
    end

    for v18, v19 in ipairs(t3) do
        t8.metaFns[v18] = getMetamethod(v19)
    end

    local _getmetatable = getmetatable
    local ok, result = pcall(_getmetatable, "")

    t8.strMt = if not ok or not result then "The metatable is locked" else result

    for v20, v21 in pairs(string) do
        t8.strKeys[v20] = true
        t8.strFns[v20] = v21
    end

    t8.dbgCount = 0
    t8.dbgFns = {}

    for v22, v23 in pairs(debug) do
        t8.dbgKeys[v22] = true
        t8.dbgFns[v22] = v23
        t8.dbgCount += 1
    end

    t8.dbgInfo = debug.info
    t8.pre = {
        ContentProvider.PreloadAsync,
        ContentProvider.GetAssetFetchStatus
    }

    return t8
end)()
local Size
local result = Instance.new
local ok

ok, result = pcall(result, "Part")

if ok and result then
    Size = result.Size
    result:Destroy()
end

local t9 = {
    function() -- line: 278
        return game
    end,
    function() -- line: 279
        return workspace
    end,
    function() -- line: 280
        -- upvalues: RemoteEvent (copy)
        return RemoteEvent
    end,
    function() -- line: 281
        return Vector3.zero
    end,
    function() -- line: 282
        return CFrame.identity
    end,
    function() -- line: 283
        return Enum
    end,
    function() -- line: 284
        return UDim2.new()
    end,
    function() -- line: 285
        return ""
    end,
    function() -- line: 286
        -- upvalues: Players (copy)
        return Players
    end,
    function() -- line: 287
        return script
    end
}

local function metaOf(p11) -- line: 290
    local ok, result = pcall(p11)

    if not ok then
        return "<err>"
    end

    local _getmetatable = getmetatable
    local ok2, result2 = pcall(_getmetatable, result)

    if not ok2 or not result2 then
        result2 = "<err>"
    end

    return result2
end

local t10 = {}

for v25, v26 in ipairs(t9) do
    t10[v25] = metaOf(v26)
end

local t11 = {
    __mode = "k"
}
local self = setmetatable({}, t11)
local t13 = {}

self[t13] = true

local t14 = {}

for i = 1, 4 do
    local v28 = v1:NextInteger(1, 1073741823)
    local v29 = v1:NextInteger(1, 1048575)

    local function v30(p12) -- line: 313
        -- upvalues: v28 (copy), v29 (copy)
        return bit32.bxor(p12, v28) + v29
    end

    local s = debug.info
    local s2

    s2, s = pcall(s, v30, "s")
    t14[i] = {
        fn = v30,
        secret = v28,
        salt = v29,
        src = if not s2 or not s then "" else s
    }
end

local v31 = false
local v32 = false
local self2 = setmetatable({}, {
    __index = function(_, p14) -- __index | line: 323
        -- upvalues: v31 (ref), v32 (ref)
        if v32 and type(p14) == "string" then
            v31 = true
        end

        return nil
    end,
    __newindex = function() -- __newindex | line: 329
        -- upvalues: v31 (ref), v32 (ref)
        if v32 then
            v31 = true
        end
    end
})

local function checkMeta(p15, p16) -- line: 336
    -- upvalues: u5 (copy), t9 (copy), metaOf (copy)
    for v34, v35 in ipairs(t9) do
        local v36 = metaOf(v35)

        if v36 ~= p16[v34] or type(v36) ~= "string" then
            p15(u5.CODES.META, v34)
        end
    end
end

local function checkInstances(p17) -- line: 345
    -- upvalues: Players (copy), u5 (copy), v1 (copy), Size (ref)
    local CODES = u5.CODES

    local function bad(p18) -- line: 347
        -- upvalues: p17 (copy), CODES (copy)
        p17(CODES.INTEG, 200 + p18)
    end

    if typeof(game) ~= "Instance" then
        bad(1)
    end

    if game.ClassName ~= "DataModel" or not game:IsA("DataModel") then
        bad(2)
    end

    if not (workspace.ClassName == "Workspace" and rawequal(workspace.Parent, game)) then
        bad(3)
    end

    if not rawequal(game:GetService("Workspace"), workspace) then
        bad(4)
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer and (LocalPlayer.ClassName ~= "Player" or not LocalPlayer:IsA("Player") or not rawequal(LocalPlayer.Parent, Players)) then
        bad(5)
    end

    local Part = Instance.new("Part")

    if Part.ClassName ~= "Part" or not Part:IsA("BasePart") or Part.Anchored ~= false or Size and Part.Size ~= Size then
        bad(6)
    end

    Part:Destroy()

    local v40 = ("n%08x"):format(v1:NextInteger(0, 2147483647))
    local Folder = Instance.new("Folder")

    Folder.Name = v40

    if Folder.Name ~= v40 or tostring(Folder) ~= v40 or Folder.ClassName ~= "Folder" then
        bad(7)
    end

    Folder:Destroy()

    local v41 = LocalPlayer and LocalPlayer.Character
    local Humanoid = v41 and v41:FindFirstChildOfClass("Humanoid")

    if Humanoid and (Humanoid.ClassName ~= "Humanoid" or not Humanoid:IsA("Humanoid")) then
        bad(8)
    end
end

local n1 = 0

local function checkGc(p19) -- line: 387
    -- upvalues: u5 (copy), isNative (copy), n1 (ref)
    local CODES = u5.CODES

    if not isNative(gcinfo) then
        p19(CODES.INTEG, 301)
    end

    if not isNative(collectgarbage) then
        p19(CODES.INTEG, 302)
    end

    local _gcinfo = gcinfo
    local ok, result = pcall(_gcinfo)
    local _collectgarbage = collectgarbage
    local count, count2 = pcall(_collectgarbage, "count")

    if ok and count and type(result) == "number" and type(count2) == "number" and not (math.abs(result - count2) > math.max(4096, count2 * 0.25)) then
        n1 = 0

        return
    end

    n1 += 1

    if n1 >= 3 then
        p19(CODES.INTEG, 303)
    end
end

local n2 = 0

local function checkStats(p20) -- line: 408
    -- upvalues: Stats (copy), ReplicatedStorage (copy), u5 (copy), isSyncCall (copy), n2 (ref)
    if typeof(Stats) == "Instance" and Stats.ClassName == "Stats" and rawequal(Stats, game:GetService("Stats")) then
        local function v45() -- line: 413
            -- upvalues: Stats (copy)
            return Stats.InstanceCount
        end

        local ok, result = pcall(v45)

        if ok and type(result) == "number" and result == result and result % 1 == 0 then
            if isSyncCall(function() -- line: 420
                -- upvalues: Stats (copy)
                return Stats.InstanceCount
            end) then
                if result < #game:GetChildren() + #workspace:GetChildren() + #ReplicatedStorage:GetChildren() or result < 10 then
                    n2 += 1

                    if n2 >= 3 then
                        p20(u5.CODES.INTEG, 401)

                        return
                    end
                else
                    n2 = 0
                end
            else
                p20(u5.CODES.INTEG, 402)
            end

            return
        end

        p20(u5.CODES.INTEG, 403)

        return
    end

    p20(u5.CODES.INTEG, 403)
end

local function checkConsole(p21) -- line: 437
    -- upvalues: LogService (copy), StarterGui (copy), u5 (copy), isNative (copy)
    local CODES = u5.CODES

    if not isNative(LogService.GetLogHistory) then
        p21(CODES.INTEG, 501)
    end

    if not (isNative(StarterGui.GetCore) and isNative(StarterGui.SetCore)) then
        p21(CODES.INTEG, 502)
    end

    if typeof(LogService.MessageOut) ~= "RBXScriptSignal" then
        p21(CODES.INTEG, 503)
    end

    local GetLogHistory = LogService.GetLogHistory
    local ok, result = pcall(GetLogHistory, LogService)

    if not ok or type(result) ~= "table" then
        p21(CODES.INTEG, 504)
    end

    local GetCore = StarterGui.GetCore
    local DevConsoleVisible, DevConsoleVisible2 = pcall(GetCore, StarterGui, "DevConsoleVisible")

    if DevConsoleVisible and type(DevConsoleVisible2) ~= "boolean" then
        p21(CODES.INTEG, 505)
    end
end

local function checkTables(p22) -- line: 458
    -- upvalues: u5 (copy), isNative (copy), t11 (copy), self (copy), t13 (copy)
    local CODES = u5.CODES
    local v46 = table.freeze({})

    if not table.isfrozen(v46) or table.isfrozen({}) then
        p22(CODES.INTEG, 601)
    end

    if getmetatable(self) ~= t11 or rawget(t11, "__mode") ~= "k" or self[t13] ~= true then
        p22(CODES.INTEG, 602)
    end

    local t18 = {}

    rawset(t18, "a", 1)

    if rawget(t18, "a") ~= 1 or not rawequal(t18, t18) then
        p22(CODES.INTEG, 603)
    end

    if not (isNative(table.freeze) and isNative(table.isfrozen) and isNative(table.create)) then
        p22(CODES.INTEG, 605)
    end
end

local function checkCanaries(p23) -- line: 477
    -- upvalues: u5 (copy), v1 (copy), t14 (copy), v31 (ref), v32 (ref), self2 (copy)
    v32 = true

    if v31 and rawequal(self2, self2) then
        v31 = false
        p23(u5.CODES.GUARD, 710)
    end

    for v47, v48 in ipairs(t14) do
        local v49 = v1:NextInteger(1, 1048575)
        local fn = v48.fn
        local ok, result = pcall(fn, v49)
        local info = debug.info
        local fn2 = v48.fn
        local s, s2 = pcall(info, fn2, "s")

        if ok then
            if result ~= bit32.bxor(v49, v48.secret) + v48.salt or not s or s2 ~= v48.src then
                p23(u5.CODES.GUARD, 700 + v47)
            end
        else
            p23(u5.CODES.GUARD, 700 + v47)
        end
    end
end

local t19 = {}
local n3 = 1
local n4 = 1

local function flagHook(p24, p25, p26) -- line: 496
    -- upvalues: t19 (copy)
    local v50 = p25 * 10000 + p26

    t19[v50] = (t19[v50] or 0) + 1

    if t19[v50] >= 2 then
        p24(p25, p26)
    end
end

local function checkHooks(p27, p28, p29) -- line: 504
    -- upvalues: u5 (copy), t2 (copy), t3 (copy), t4 (copy), getMetamethod (copy), isSyncCall (copy), findMaxWrapDepth (copy), isWrapOverflow (copy), isTostringHooked (copy), isNative (copy), currentGlobal (copy), n3 (ref), n4 (ref), flagHook (copy)
    local MetaMethodHook = p28.Detections.MetaMethodHook

    if not (MetaMethodHook and MetaMethodHook.Enabled) then
        return
    end

    local HOOK = u5.CODES.HOOK
    local v51 = findMaxWrapDepth(function() -- line: 510
    end)

    if MetaMethodHook.CheckGlobals then
        for v52, v53 in ipairs(u5.GLOBALS) do
            local v54 = currentGlobal(v53)
            local v55 = p29.globals[v52]

            if v54 ~= nil and v55 ~= nil then
                if v54 == v55 then
                    if not isNative(v54) then
                        flagHook(p27, HOOK, 1100 + v52)
                    end
                else
                    flagHook(p27, HOOK, 1200 + v52)
                end
            end
        end

        if v51 >= 40 then
            for _ = 1, 4 do
                local v56 = n3

                n3 = n3 % #u5.GLOBALS + 1

                local v58 = currentGlobal(u5.GLOBALS[v56])

                if v58 ~= nil and v58 ~= print and v58 ~= warn and isWrapOverflow(v58, v51) then
                    flagHook(p27, HOOK, v56 + 1300)
                end
            end
        end
    end

    if MetaMethodHook.CheckNatives then
        for v59, v60 in ipairs(u5.NATIVES) do
            local v61 = t2[v60]
            local v62 = p29.natives[v59]

            if v61 and v62 ~= nil then
                local ok, result = pcall(v61)

                if ok and result ~= nil then
                    if result == v62 then
                        if not isNative(result) then
                            flagHook(p27, HOOK, 2100 + v59)
                        end
                    else
                        flagHook(p27, HOOK, 2200 + v59)
                    end
                end
            end
        end

        if v51 >= 40 then
            for _ = 1, 4 do
                local v63 = n4

                n4 = n4 % #u5.NATIVES + 1

                local v65 = t2[u5.NATIVES[v63]]
                local ok, result = pcall(v65)

                if ok and result ~= nil then
                    if isWrapOverflow(result, v51) then
                        flagHook(p27, HOOK, v63 + 2300)
                    elseif isTostringHooked(result, false) then
                        flagHook(p27, HOOK, v63 + 2400)
                    end
                end
            end
        end
    end

    if MetaMethodHook.CheckProbes then
        for v66, v67 in ipairs(t3) do
            local ok, result = pcall(v67)

            if ok then
                flagHook(p27, HOOK, 3100 + v66)
            elseif type(result) == "string" then
                local v68 = getMetamethod(v67)
                local v69 = p29.metaFns and p29.metaFns[v66]

                if v69 == nil or v68 == v69 and isNative(v68) then
                    if v68 ~= nil then
                        if v51 >= 40 and isWrapOverflow(v68, v51) then
                            flagHook(p27, HOOK, 3400 + v66)
                        elseif isTostringHooked(v68, v66 == 2) then
                            flagHook(p27, HOOK, 3500 + v66)
                        end
                    end
                else
                    flagHook(p27, HOOK, 3200 + v66)
                end
            else
                flagHook(p27, HOOK, 3100 + v66)
            end
        end

        for v70, v71 in ipairs(t4) do
            if not isSyncCall(v71) then
                flagHook(p27, HOOK, 3300 + v70)
            end
        end
    end
end

local function checkString(p30, p31, p32) -- line: 592
    -- upvalues: u5 (copy), isNative (copy)
    local StringMetatable = p31.Detections.StringMetatable

    if not (StringMetatable and StringMetatable.Enabled) then
        return
    end

    local STR = u5.CODES.STR
    local mt = getmetatable("")

    if type(mt) ~= "string" or mt ~= p32.strMt then
        p30(STR, 1)
    end

    local function v72() -- line: 602
        return ("").format
    end

    local ok, result = pcall(v72)

    if not ok or result ~= string.format then
        p30(STR, 2)
    end

    for v73, v74 in pairs(string) do
        if p32.strKeys[v73] then
            if v74 == p32.strFns[v73] then
                if not isNative(v74) then
                    p30(STR, 5)
                end
            else
                p30(STR, 4)
            end
        else
            p30(STR, 3)
        end
    end
end

local function checkDebug(p33, p34, p35) -- line: 619
    -- upvalues: u5 (copy), findMaxWrapDepth (copy), isWrapOverflow (copy), isNative (copy)
    local DebugLibrary = p34.Detections.DebugLibrary

    if not (DebugLibrary and DebugLibrary.Enabled) then
        return
    end

    local DBG = u5.CODES.DBG

    if not (type(debug) == "table" and typeof(debug) == "table") then
        p33(DBG, 102)
    else
        for v77, v78 in ipairs(DebugLibrary.ForbiddenKeys) do
            if rawget(debug, v78) ~= nil then
                p33(DBG, v77)
            end
        end

        if debug.info ~= p35.dbgInfo or not isNative(debug.info) then
            p33(DBG, 100)
        end

        local n5 = 0

        for v79, v80 in pairs(debug) do
            n5 += 1

            if p35.dbgKeys[v79] then
                if p35.dbgFns and (v80 ~= p35.dbgFns[v79] or not isNative(v80)) then
                    p33(DBG, 100)
                end
            else
                p33(DBG, 101)
            end
        end

        if p35.dbgCount and n5 ~= p35.dbgCount then
            p33(DBG, 103)
        end

        local v81 = findMaxWrapDepth(function() -- line: 649
        end)

        if v81 >= 40 and isWrapOverflow(debug.info, v81) then
            p33(DBG, 104)
        end
    end
end

local function checkPreload(p36, p37, p38) -- line: 655
    -- upvalues: ContentProvider (copy), u5 (copy), isNative (copy)
    local PreloadTamper = p37.Detections.PreloadTamper

    if not (PreloadTamper and PreloadTamper.Enabled) then
        return
    end

    local PRE = u5.CODES.PRE
    local t20 = {
        ContentProvider.PreloadAsync,
        ContentProvider.GetAssetFetchStatus
    }

    for v82, v83 in ipairs(t20) do
        if v83 == p38.pre[v82] then
            if not isNative(v83) then
                p36(PRE, 20 + v82)
            end
        else
            p36(PRE, 10 + v82)
        end
    end
end

local function checkContext(p39, p40) -- line: 671
    -- upvalues: ScriptContext (copy), LogService (copy), u5 (copy), isNative (copy)
    local ScriptContextHook = p40.Detections.ScriptContextHook

    if not (ScriptContextHook and ScriptContextHook.Enabled) then
        return
    end

    local CTX = u5.CODES.CTX

    if typeof(ScriptContext.Error) ~= "RBXScriptSignal" or typeof(LogService.MessageOut) ~= "RBXScriptSignal" then
        p39(CTX, 3)
    end

    if not isNative(ScriptContext.Error.Connect) then
        p39(CTX, 1)
    end
end

local function spyProbe(p41, p42) -- line: 686
    -- upvalues: u5 (copy)
    local v84 = false
    local t21 = {
        __index = function() -- __index | line: 689
            -- upvalues: v84 (ref)
            v84 = true

            return nil
        end,
        __newindex = function() -- __newindex | line: 693
            -- upvalues: v84 (ref)
            v84 = true
        end,
        __tostring = function() -- __tostring | line: 696
            -- upvalues: v84 (ref)
            v84 = true

            return ""
        end,
        __len = function() -- __len | line: 700
            -- upvalues: v84 (ref)
            v84 = true

            return 0
        end,
        __iter = function() -- __iter | line: 704
            -- upvalues: v84 (ref)
            v84 = true

            return function() -- line: 706
                return nil
            end
        end
    }
    local self = setmetatable({}, t21)
    local probe = p42.probe

    if pcall(probe, self) and v84 then
        p41(u5.CODES.SPY, 1)
    end
end

local function lowerList(p43) -- line: 718
    local t23 = {}

    for v86, v87 in ipairs(p43) do
        t23[v86] = string.lower(v87)
    end

    return t23
end

local function lowerIndexSet(p44) -- line: 726
    local t24 = {}

    for v88, v89 in ipairs(p44) do
        t24[string.lower(v89)] = v88
    end

    return t24
end

local function matchPattern(p45, p46) -- line: 734
    if type(p46) ~= "string" or string.sub(p46, 1, 9) == "[Sideeye]" then
        return nil
    end

    local v90 = string.lower(p46)

    for v91, v92 in ipairs(p45) do
        if string.find(v90, v92, 1, true) then
            return v91
        end
    end

    return nil
end

local function scanThread(p47) -- line: 747
    -- upvalues: u5 (copy), CoreGui3 (ref)
    if not CoreGui3 then
        return
    end

    local function v93() -- line: 751
        -- upvalues: CoreGui3 (ref)
        return #CoreGui3:GetChildren()
    end

    local ok, result = pcall(v93)

    if ok and result > 0 then
        p47(u5.CODES.THREAD, 1)

        return
    end

    local function v94() -- line: 758
        -- upvalues: CoreGui3 (ref)
        return CoreGui3:FindFirstChild("RobloxGui")
    end

    local ok2, result2 = pcall(v94)

    if ok2 and result2 then
        p47(u5.CODES.THREAD, 2)
    end
end

local function scanCore(p48, p49) -- line: 766
    -- upvalues: Players (copy), u5 (copy), CoreGui3 (ref)
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui then
        for _, child in ipairs(PlayerGui:GetChildren()) do
            local v95 = p49[string.lower(child.Name)]

            if v95 then
                p48(u5.CODES.CORE, v95)
            end
        end
    end

    if CoreGui3 then
        local function v96() -- line: 778
            -- upvalues: p48 (copy), p49 (copy), u5 (copy), CoreGui3 (ref)
            for _, child in ipairs(CoreGui3:GetChildren()) do
                local v97 = p49[string.lower(child.Name)]

                if v97 then
                    p48(u5.CODES.CORE, 100 + v97)
                end
            end
        end

        pcall(v96)
    end
end

local t25 = {
    ScreenGui = true,
    BillboardGui = true,
    SurfaceGui = true
}

local function watchGuiInjection(p50, p51) -- line: 791
    -- upvalues: Players (copy), u5 (copy), CoreGui3 (ref), t25 (copy)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        task.spawn(function() -- line: 796
            -- upvalues: p50 (copy), p51 (copy), LocalPlayer (copy), u5 (copy), CoreGui3 (ref), t25 (copy)
            local v98 = LocalPlayer:WaitForChild("PlayerGui", 30)

            if not v98 then
                return
            end

            task.wait(p51.StartupDelay or 4)

            local t26 = {}

            for _, v99 in ipairs(p51.AllowedNames) do
                t26[v99] = true
            end

            v98.ChildAdded:Connect(function(p52) -- line: 806
                -- upvalues: v98 (copy), t26 (copy), p50 (copy), p51 (copy), u5 (copy), CoreGui3 (ref), t25 (copy)
                if t25[p52.ClassName] then
                    local Name = p52.Name

                    if not t26[Name] and Name ~= "SideeyeScreen" and Name ~= "SideeyeToast" and Name ~= "SideeyeNotice" and not (p51.AllowGuidNames and string.match(Name, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$")) then
                        task.delay(p51.ReportDelay or 0.25, function() -- line: 817
                            -- upvalues: p52 (copy), Name (copy), v98 (copy), p50 (copy), u5 (copy), CoreGui3 (ref)
                            local function v100() -- line: 818
                                -- upvalues: p52 (copy)
                                return p52.Parent
                            end

                            local ok, result = pcall(v100)

                            if ok and (result == nil or result == v98) then
                                return
                            end

                            local function v101() -- line: 824
                                -- upvalues: p52 (copy), CoreGui3 (ref)
                                return CoreGui3 ~= nil and (p52:IsDescendantOf(CoreGui3))
                            end

                            local ok2, result2 = pcall(v101)

                            if ok2 and result2 then
                                p50(u5.CODES.GUI, 2, Name, ("GUI:%s:%d"):format(Name, os.clock() // 10))
                            end
                        end)
                    end
                end
            end)
        end)
    end
end

local function armDecoys(p53, p54) -- line: 836
    -- upvalues: ReplicatedStorage (copy), u5 (copy)
    local t27 = {}

    for v102, v103 in ipairs(p54.Decoys) do
        local new = Instance.new
        local v104 = v103[1]
        local ok, result = pcall(new, v104)

        if ok and result then
            result.Name = v103[2]
            result.Parent = ReplicatedStorage
            t27[result] = v102

            local function hit(p55) -- line: 844
                -- upvalues: p53 (copy), v102 (copy), u5 (copy)
                p53(u5.CODES.TRAP, v102 * 10 + p55)
            end

            result.AncestryChanged:Connect(function(_, p57) -- line: 847
                -- upvalues: hit (copy), ReplicatedStorage (copy)
                if p57 ~= ReplicatedStorage then
                    hit(1)
                end
            end)
            result:GetPropertyChangedSignal("Name"):Connect(function() -- line: 852
                -- upvalues: hit (copy)
                hit(2)
            end)
            result.AttributeChanged:Connect(function() -- line: 855
                -- upvalues: hit (copy)
                hit(3)
            end)
            result.ChildAdded:Connect(function() -- line: 858
                -- upvalues: hit (copy)
                hit(4)
            end)
        end
    end

    local GetService = game.GetService
    local _game = game
    local Selection, Selection2 = pcall(GetService, _game, "Selection")

    if Selection and Selection2 then
        local function v105() -- line: 865
            -- upvalues: p53 (copy), t27 (copy), Selection2 (copy), u5 (copy)
            Selection2.SelectionChanged:Connect(function() -- line: 866
                -- upvalues: p53 (copy), t27 (copy), Selection2 (copy), u5 (copy)
                local Get = Selection2.Get
                local ok, result = pcall(Get, Selection2)

                if ok and type(result) == "table" then
                    for _, v106 in ipairs(result) do
                        local v107 = t27[v106]

                        if v107 then
                            p53(u5.CODES.TRAP, v107 * 10 + 5)
                        end
                    end
                end
            end)
        end

        pcall(v105)
    end
end

local function armFocus(p58, p59) -- line: 882
    -- upvalues: Players (copy), StarterGui (copy), UserInputService (copy), GuiService (copy), TextChatService (copy), u5 (copy)
    local t28 = {}

    for _, v108 in ipairs(p59.AllowedNames) do
        t28[v108] = true
    end

    local function v109() -- line: 887
        -- upvalues: TextChatService (copy)
        return TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
    end

    local ok, result = pcall(v109)

    local function isRobloxUi() -- line: 890
        -- upvalues: ok (ref), result (ref), GuiService (copy), TextChatService (copy)
        if not result then
            local function v110() -- line: 892
                -- upvalues: TextChatService (copy)
                return TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
            end

            ok, result = pcall(v110)
        end

        if ok and result and result.IsFocused then
            return true
        end

        local function v111() -- line: 899
            -- upvalues: GuiService (copy)
            return GuiService.MenuIsOpen
        end

        local ok2, result2 = pcall(v111)

        return ok2 and result2
    end

    local t29 = {}
    local v112 = false
    local v113 = p59.DecaySeconds or 120

    UserInputService.TextBoxFocused:Connect(function(p60) -- line: 908
        -- upvalues: p58 (copy), p59 (copy), t28 (copy), isRobloxUi (copy), t29 (copy), v112 (ref), v113 (copy), Players (copy), StarterGui (copy), u5 (copy)
        if not (p60 and p60:IsA("TextBox")) then
            return
        end

        local LocalPlayer = Players.LocalPlayer
        local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if PlayerGui and p60:IsDescendantOf(PlayerGui) or p60:IsDescendantOf(workspace) or p60:IsDescendantOf(StarterGui) or t28[p60.Name] then
            return
        end

        local GetFullName = p60.GetFullName
        local ok, result = pcall(GetFullName, p60)

        if ok and type(result) == "string" then
            local v114 = string.lower(result)

            if string.find(v114, "experiencechat", 1, true) or string.find(v114, "robloxgui", 1, true) or string.find(v114, "topbar", 1, true) or string.find(v114, "devconsole", 1, true) or string.find(v114, "settings", 1, true) then
                return
            end
        end

        task.defer(function() -- line: 931
            -- upvalues: p58 (copy), p59 (copy), isRobloxUi (copy), t29 (copy), v112 (ref), v113 (copy), u5 (copy)
            if isRobloxUi() then
                return
            end

            local elapsed = os.clock()

            for i = #t29, 1, -1 do
                if elapsed - t29[i] > v113 then
                    table.remove(t29, i)
                end
            end

            t29[#t29 + 1] = elapsed

            if v112 then
                return
            end

            if #t29 >= math.max(p59.Strikes or 3, 3) then
                v112 = true
                p58(u5.CODES.FOCUS, #t29)
            end
        end)
    end)
end

local function generatePoisonTree(p61) -- line: 950
    -- upvalues: v1 (copy), hex (copy)
    local Folder = Instance.new("Folder")

    Folder.Name = hex(p61.RootNameLength or 16)

    local v117 = p61.MaxNodes or 1200
    local v118 = p61.MaxDepth or 24
    local v119 = p61.BranchMin or 1
    local v120 = p61.BranchMax or 3
    local v121 = p61.ChunkSize or 25
    local t30 = {}
    local t31 = {
        { Folder, 0 }
    }
    local n6 = 0
    local n7 = 0

    while #t31 > 0 and n6 < v117 do
        local v122 = v1:NextNumber() < 0.7 and #t31 or v1:NextInteger(1, #t31)
        local v123 = table.remove(t31, v122)
        local v124 = v123[1]
        local v125 = v123[2]

        if v125 < v118 then
            for _ = 1, v1:NextInteger(v119, v120) do
                if v117 <= n6 then
                    break
                end

                local v126 = v125 + 1
                local Folder = Instance.new("Folder")

                Folder.Name = "N_" .. v126 .. hex(v126)
                Folder.Parent = v124
                n6 += 1
                t30[n6] = Folder
                t31[#t31 + 1] = { Folder, v126 }
                n7 += 1

                if v121 <= n7 then
                    n7 = 0
                    task.wait(p61.ChunkDelay or 0)
                end
            end
        end
    end

    return Folder, t30
end

local function startPoisonTree(p62, p63) -- line: 987
    -- upvalues: ReplicatedStorage (copy), RunService (copy), u5 (copy), generatePoisonTree (copy)
    if p63 and p63.Enabled and (not p63.DisableInStudio or not RunService:IsStudio()) then
        local POISON = u5.CODES.POISON

        task.spawn(function() -- line: 995
            -- upvalues: p62 (copy), p63 (copy), POISON (copy), ReplicatedStorage (copy), generatePoisonTree (copy)
            local v127, v128 = generatePoisonTree(p63)

            v127.Parent = ReplicatedStorage

            local v129 = false

            local function trip(p64) -- line: 1000
                -- upvalues: v129 (ref), p62 (copy), POISON (copy)
                if not v129 then
                    v129 = true
                    p62(POISON, p64)
                end
            end

            v127.DescendantAdded:Connect(function() -- line: 1008
                -- upvalues: trip (copy)
                trip(1)
            end)
            v127.DescendantRemoving:Connect(function() -- line: 1011
                -- upvalues: trip (copy)
                trip(2)
            end)
            v127.AncestryChanged:Connect(function(_, p66) -- line: 1014
                -- upvalues: trip (copy), ReplicatedStorage (copy)
                if p66 ~= ReplicatedStorage then
                    trip(3)
                end
            end)
            v127:GetPropertyChangedSignal("Name"):Connect(function() -- line: 1019
                -- upvalues: trip (copy)
                trip(4)
            end)

            for _, v130 in ipairs(v128) do
                v130:GetPropertyChangedSignal("Name"):Connect(function() -- line: 1023
                    -- upvalues: trip (copy)
                    trip(5)
                end)
            end
        end)
    end
end

local v131 = Random.new()

local function makeBaitName(p67) -- line: 1032
    -- upvalues: HttpService (copy), u5 (copy), hex (copy), v131 (copy)
    if type(p67.Prefix) ~= "string" or p67.Prefix == "" then
        return u5.camoName(v131)
    end

    local v132 = p67.NameFormat == "uuid"
    local ok, result

    if v132 then
        local GenerateGUID = HttpService.GenerateGUID

        ok, result = pcall(GenerateGUID, HttpService, false)
    end

    if not v132 or not ok then
        return p67.Prefix .. hex(8)
    end

    return p67.Prefix .. result
end

local function startSelectionTrap(p68, p69) -- line: 1045
    -- upvalues: ReplicatedStorage (copy), UserInputService (copy), RunService (copy), u5 (copy), makeBaitName (copy)
    if not p69 or not p69.Enabled or p69.DisableInStudio and RunService:IsStudio() then
        return
    end

    local SELTRAP = u5.CODES.SELTRAP
    local Folder = Instance.new("Folder")
    local v133 = makeBaitName(p69)
    local v134 = v133

    Folder.Name = v133
    Folder.Parent = ReplicatedStorage

    local v135 = false
    local n8 = 0

    local function trip(p70) -- line: 1060
        -- upvalues: p68 (copy), SELTRAP (copy), v135 (ref)
        if not v135 then
            v135 = true
            p68(SELTRAP, p70)
        end
    end

    local function rotate() -- line: 1068
        -- upvalues: p69 (copy), Folder (copy), v134 (ref), n8 (ref), makeBaitName (copy)
        local elapsed = os.clock()

        if elapsed - n8 < (p69.MinRenameInterval or 1.5) then
            return
        end

        n8 = elapsed
        v134 = makeBaitName(p69)
        Folder.Name = v134
    end

    Folder:GetPropertyChangedSignal("Name"):Connect(function() -- line: 1078
        -- upvalues: Folder (copy), v134 (ref), trip (copy)
        if Folder.Name ~= v134 then
            trip(1)
        end
    end)
    Folder.AncestryChanged:Connect(function(_, p72) -- line: 1083
        -- upvalues: trip (copy), ReplicatedStorage (copy)
        if p72 ~= ReplicatedStorage then
            trip(2)
        end
    end)
    Folder.ChildAdded:Connect(function() -- line: 1088
        -- upvalues: trip (copy)
        trip(3)
    end)
    Folder.AttributeChanged:Connect(function() -- line: 1091
        -- upvalues: trip (copy)
        trip(4)
    end)
    Folder.Destroying:Connect(function() -- line: 1094
        -- upvalues: trip (copy)
        trip(5)
    end)
    UserInputService.InputBegan:Connect(function() -- line: 1098
        -- upvalues: rotate (copy)
        rotate()
    end)

    local GetService = game.GetService
    local _game = game
    local Selection, Selection2 = pcall(GetService, _game, "Selection")

    if Selection and Selection2 then
        local function v136() -- line: 1104
            -- upvalues: Folder (copy), trip (copy), rotate (copy), Selection2 (copy)
            Selection2.SelectionChanged:Connect(function() -- line: 1105
                -- upvalues: Folder (copy), trip (copy), rotate (copy), Selection2 (copy)
                rotate()

                local Get = Selection2.Get
                local ok, result = pcall(Get, Selection2)

                if ok and type(result) == "table" then
                    for _, v137 in ipairs(result) do
                        if v137 == Folder then
                            trip(6)
                        end
                    end
                end
            end)
        end

        pcall(v136)
    end
end

function t1.start(p73, p74, p75) -- line: 1121
    -- upvalues: LogService (copy), u5 (copy), v24 (copy), t10 (copy), checkMeta (copy), checkInstances (copy), checkGc (copy), checkStats (copy), checkConsole (copy), checkTables (copy), checkCanaries (copy), checkHooks (copy), checkString (copy), checkDebug (copy), checkPreload (copy), checkContext (copy), spyProbe (copy), lowerList (copy), lowerIndexSet (copy), matchPattern (copy), scanThread (copy), scanCore (copy), watchGuiInjection (copy), armDecoys (copy), armFocus (copy), startPoisonTree (copy), startSelectionTrap (copy)
    local Detections = p74.Detections
    local v139 = math.max(p74.ScanInterval or 6, 2)

    if Detections.ClientHoneypot and Detections.ClientHoneypot.Enabled then
        armDecoys(p73, Detections.ClientHoneypot)
    end

    if Detections.TextBoxFocus and Detections.TextBoxFocus.Enabled then
        armFocus(p73, Detections.TextBoxFocus)
    end

    startPoisonTree(p73, Detections.PoisonTree)
    startSelectionTrap(p73, Detections.SelectionTrap)
    task.spawn(function() -- line: 1135
        -- upvalues: p73 (copy), p74 (copy), v139 (copy), u5 (copy), v24 (copy), checkHooks (copy), checkString (copy), checkDebug (copy), checkPreload (copy), checkContext (copy)
        task.wait(p74.StartupDelay or 3)

        while true do
            u5.beat(2)
            pcall(checkHooks, p73, p74, v24)
            pcall(checkString, p73, p74, v24)
            pcall(checkDebug, p73, p74, v24)
            pcall(checkPreload, p73, p74, v24)
            pcall(checkContext, p73, p74)
            task.wait(v139)
        end
    end)

    local RemoteSpy = Detections.RemoteSpy

    if RemoteSpy and RemoteSpy.Enabled then
        task.spawn(function() -- line: 1150
            -- upvalues: p73 (copy), p75 (copy), RemoteSpy (copy), spyProbe (copy)
            task.wait(12)

            while true do
                pcall(spyProbe, p73, p75)
                task.wait((math.max(RemoteSpy.ProbeInterval or 25, 5)))
            end
        end)
    end

    local ThreadCheck, CoreAssetScan, LogScan = Detections.ThreadCheck, Detections.CoreAssetScan, Detections.LogScan
    local v141, v142

    if CoreAssetScan and CoreAssetScan.Enabled then
        local v143 = lowerIndexSet(CoreAssetScan.GuiNames)

        if v143 then
            v141 = v143
            v142 = true
        else
            v142 = false
        end
    else
        v142 = false
    end

    if not v142 then
        v141 = nil
    end

    local v144, v145

    if LogScan and LogScan.Enabled then
        local v146 = lowerList(LogScan.Patterns)

        if v146 then
            v144 = v146
            v145 = true
        else
            v145 = false
        end
    else
        v145 = false
    end

    if not v145 then
        v144 = nil
    end

    if v144 then
        local v147 = v144

        local function v148() -- line: 1164
            -- upvalues: p73 (copy), v147 (copy), LogService (copy), u5 (copy), matchPattern (copy)
            LogService.MessageOut:Connect(function(p76) -- line: 1165
                -- upvalues: p73 (copy), v147 (copy), u5 (copy), matchPattern (copy)
                local v149 = matchPattern(v147, p76)

                if v149 then
                    p73(u5.CODES.LOG, v149)
                end
            end)
        end

        pcall(v148)
    end

    task.spawn(function() -- line: 1174
        -- upvalues: p73 (copy), p74 (copy), v139 (copy), ThreadCheck (copy), v144 (ref), v141 (ref), LogService (copy), u5 (copy), matchPattern (copy), scanThread (copy), scanCore (copy)
        task.wait(p74.StartupDelay or 3)

        local v150 = -math.huge

        while true do
            u5.beat(3)

            if ThreadCheck and ThreadCheck.Enabled then
                pcall(scanThread, p73)
            end

            if v141 then
                pcall(scanCore, p73, v141)
            end

            if v144 then
                local function v151() -- line: 1186
                    -- upvalues: v150 (ref), p73 (copy), v144 (ref), LogService (copy), u5 (copy), matchPattern (copy)
                    local v152 = v150

                    for _, v153 in ipairs(LogService:GetLogHistory()) do
                        if v153.timestamp > v150 then
                            local v154 = matchPattern(v144, v153.message)

                            if v154 then
                                p73(u5.CODES.LOG, v154)
                            end

                            if v152 < v153.timestamp then
                                v152 = v153.timestamp
                            end
                        end
                    end

                    v150 = v152
                end

                pcall(v151)
            end

            task.wait(v139)
        end
    end)

    if Detections.GuiInjection and Detections.GuiInjection.Enabled then
        watchGuiInjection(p73, Detections.GuiInjection)
    end

    local MetatableTamper, ClientIntegrity, ThreadGuard = Detections.MetatableTamper, Detections.ClientIntegrity, Detections.ThreadGuard
    local v155 = MetatableTamper and MetatableTamper.Enabled
    local v156 = ClientIntegrity and ClientIntegrity.Enabled
    local v157 = ThreadGuard and ThreadGuard.Enabled

    if not v155 and not v156 and not v157 then
        task.spawn(function() -- line: 1238
            -- upvalues: u5 (copy)
            while true do
                u5.beat(6)
                task.wait(5)
            end
        end)
    else
        local v158 = math.max(ClientIntegrity and ClientIntegrity.Interval or 10, 3)

        task.spawn(function() -- line: 1217
            -- upvalues: p73 (copy), p74 (copy), v158 (copy), v155 (copy), v156 (copy), v157 (copy), u5 (copy), t10 (copy), checkMeta (copy), checkInstances (copy), checkGc (copy), checkStats (copy), checkConsole (copy), checkTables (copy), checkCanaries (copy)
            task.wait(p74.StartupDelay or 3)

            while true do
                u5.beat(6)

                if v155 then
                    pcall(checkMeta, p73, t10)
                end

                if v156 then
                    pcall(checkInstances, p73)
                    pcall(checkGc, p73)
                    pcall(checkStats, p73)
                    pcall(checkConsole, p73)
                    pcall(checkTables, p73)
                end

                if v157 then
                    pcall(checkCanaries, p73)
                end

                task.wait(v158)
            end
        end)
    end
end

return table.freeze(t1)
