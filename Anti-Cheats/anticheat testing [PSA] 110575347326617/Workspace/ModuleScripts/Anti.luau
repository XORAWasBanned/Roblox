-- Path: 𘏢扩𖮃䱽慃賘韎.Terrain.Anti
-- https://lua.expert

client = nil
service = nil
Pcall = nil
Routine = nil
GetEnv = nil
origEnv = nil
logError = nil

return function(_, p2) -- line: 12
    local v1 = p2(nil, {
        script = script
    })

    setfenv(1, v1)

    local _ = _G
    local _game = game
    local _ = script
    local _getfenv = getfenv
    local _ = setfenv
    local _workspace = workspace
    local _getmetatable = getmetatable
    local _setmetatable = setmetatable
    local _ = loadstring
    local _coroutine = coroutine
    local _rawequal = rawequal
    local _ = typeof
    local _ = print
    local _ = math
    local _warn = warn
    local _ = error
    local _pcall = pcall
    local _xpcall = xpcall
    local _select = select
    local _ = rawset
    local _ = rawget
    local _ = ipairs
    local _ = pairs
    local _ = next
    local _ = Rect
    local _ = Axes
    local _ = os
    local _time = time
    local _ = Faces
    local _ = unpack
    local _string = string
    local _ = Color3
    local _newproxy = newproxy
    local _tostring = tostring
    local _ = tonumber
    local _Instance = Instance
    local _ = TweenInfo
    local _ = BrickColor
    local _ = NumberRange
    local _ = ColorSequence
    local _ = NumberSequence
    local TouchEnabled = ColorSequenceKeypoint
    local _ = NumberSequenceKeypoint
    local _ = PhysicalProperties
    local _ = Region3int16
    local _ = Vector3int16
    local _ = require
    local _table = table
    local _type = type
    local _ = wait
    local _Enum = Enum
    local _ = UDim
    local _ = UDim2
    local _ = Vector2
    local _ = Vector3
    local _ = Region3
    local _ = CFrame
    local _ = Ray
    local _ = delay
    local v2, Process, UI, Variables
    local service, client = v1.service, v1.client
    local Core, Remote, Functions, Disconnect = client.Core, client.Remote, client.Functions, client.Disconnect
    local Send, Get = client.Remote.Send, client.Remote.Get
    local NetworkClient = service.NetworkClient
    local Kill = client.Kill
    local LocalPlayer = service.Players.LocalPlayer
    local v3 = _select(2, _pcall(service.RunService.IsStudio, service.RunService))
    local Kick = LocalPlayer.Kick
    local v4 = service.GuiService:IsTenFootInterface()

    TouchEnabled = service.UserInputService.TouchEnabled and not service.UserInputService.KeyboardEnabled and not service.UserInputService.MouseEnabled

    local function Init() -- line: 55
        -- upvalues: v2 (ref), Process (ref), UI (ref), Variables (ref), client (copy)
        UI = client.UI
        v2 = client.Anti
        Variables = client.Variables
        Process = client.Process
        v2.Init = nil
    end

    local function RunAfterLoaded() -- line: 64
        -- upvalues: v2 (ref), service (copy)
        service.Player.Changed:Connect(function() -- line: 65
            -- upvalues: v2 (ref), service (copy)
            if v2.RLocked(service.Player) then
                v2.Detected("kick", "Player is Roblox Locked")
            end
        end)
        v2.RunAfterLoaded = nil
    end

    local function RunLast() -- line: 74
        -- upvalues: v2 (ref)
        v2.RunLast = nil
    end

    _getfenv().client = nil
    _getfenv().service = nil
    _getfenv().script = nil

    local function v5(p3, p4, p5) -- line: 82
        -- upvalues: _getfenv (copy), _workspace (copy), _coroutine (copy), _pcall (copy), _tostring (copy), service (copy), Disconnect (copy), Send (copy), NetworkClient (copy), Kill (copy), LocalPlayer (copy), v3 (copy), v4 (copy), TouchEnabled (ref)
        local v6 = _getfenv(debug.info(_coroutine.running(), 0, "f"))

        if not (v6 and v6.getgenv) and v6 and v6._G and v6.shared and v6.game then
            local pcall2, Send2, v7, v8

            if NetworkClient and p3 ~= "_" then
                pcall2 = _pcall
                Send2 = Send
                v7 = _tostring(p4)
                v8 = if v4 then " - On Xbox" elseif TouchEnabled then " - On mobile" else ""
                pcall2(Send2, "Detected", p3, v7 .. v8)
                task.wait(0.5)

                if p3 ~= "kick" or v3 then
                    if p3 == "crash" and not v3 then
                        Kill(p4)
                    end
                elseif p5 then
                    LocalPlayer:Kick(":" .. ":" .. " " .. "A" .. "d" .. "o" .. "n" .. "i" .. "s" .. " " .. "A" .. "n" .. "t" .. "i" .. " " .. "C" .. "h" .. "e" .. "a" .. "t" .. ":" .. ":" .. "\n" .. _tostring(p4))
                else
                    Disconnect(p4)
                end
            end

            return true
        end

        _pcall(_workspace.ClearAllChildren, _workspace)
        _pcall(service.Players.ClearAllChildren, service.Players)
        _pcall(service.ReplicatedStorage.ClearAllChildren, service.ReplicatedStorage)

        while true do
        end
    end

    local v9, v10, v11

    task.spawn(_xpcall, function() -- line: 115
        -- upvalues: v5 (copy), v9 (ref), v10 (ref), v11 (ref)
        v9, v10, v11 = debug.info(v5, "nsl")
    end, function() -- line: 117
        -- upvalues: _pcall (copy), Disconnect (copy), Kill (copy), LocalPlayer (copy), Kick (copy), v5 (copy)
        v5("crash", "Tamper Protection 0xCCD44")
        task.wait(1)
        _pcall(Disconnect, "Adonis_0xCCD44")
        _pcall(Kill, "Adonis_0xCCD44")
        _pcall(Kick, LocalPlayer, "Adonis_0xCCD44")
    end)

    local function compareTables(p6, p7) -- line: 125
        -- upvalues: _rawequal (copy), service (copy)
        if service.CountTable(p6) ~= service.CountTable(p7) then
            return false
        end

        for v12, _ in p6 do
            if not _rawequal(p6[v12], p7[v12]) then
                return false
            end
        end

        return true
    end

    local v15 = _newproxy(true)
    local freeze = _getmetatable(v15)

    freeze.__index = function() -- line: 144
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0x215F")

        return task.wait(200)
    end

    freeze.__newindex = function() -- line: 150
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0x86F1")

        return task.wait(200)
    end

    freeze.__tostring = function() -- line: 156
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0xC0BD0")

        return task.wait(200)
    end

    freeze.__unm = function() -- line: 162
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0x10F00")

        return task.wait(200)
    end

    freeze.__add = function() -- line: 168
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0x60DC3")

        return task.wait(200)
    end

    freeze.__sub = function() -- line: 174
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0x90F5D")

        return task.wait(200)
    end

    freeze.__mul = function() -- line: 180
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0x19999")

        return task.wait(200)
    end

    freeze.__div = function() -- line: 186
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0x1D14AC")

        return task.wait(200)
    end

    freeze.__mod = function() -- line: 192
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0x786C64")

        return task.wait(200)
    end

    freeze.__pow = function() -- line: 198
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0x1D948C")

        return task.wait(200)
    end

    freeze.__len = function() -- line: 204
        -- upvalues: v5 (copy)
        v5("kick", "Proxy metaMethod 0xBE931")

        return task.wait(200)
    end

    freeze.__metatable = "The metatable is locked"

    local v16 = _table.freeze({
        indexInstance = {},
        newindexInstance = {},
        namecallInstance = {},
        indexEnum = {},
        namecallEnum = {},
        eqEnum = {}
    })
    local t1 = {}
    local v17 = service.UnWrap(_game)

    local function checkStack(p8) -- line: 228
        -- upvalues: v16 (copy)
        local v18 = #v16[p8] <= 0

        for i = 3, 4 do
            local f = debug.info(i, "f")

            if v18 then
                v16[p8][i] = f
            elseif v16[p8][i] ~= f then
                return true
            end
        end

        return false
    end

    local function isMethamethodValid(p9) -- line: 244
        -- upvalues: _type (copy)
        return not not (p9 and _type(p9) == "function" and debug.info(p9, "s") == "[C]" and debug.info(p9, "l") == -1 and debug.info(p9, "n") == "" and debug.info(p9, "a") == 0)
    end

    local v39 = _table.freeze({
        indexInstance = _table.freeze({
            "kick",
            function() -- line: 260
                -- upvalues: _pcall (copy), _xpcall (copy), compareTables (copy), v15 (copy), t1 (copy), v17 (copy), checkStack (copy), isMethamethodValid (copy)
                local v19 = false
                local v20
                local v21, v22 = _xpcall(function() -- line: 264
                    -- upvalues: v17 (copy)
                    local _ = v17.____________
                end, function() -- line: 266
                    -- upvalues: v19 (ref), v20 (ref), checkStack (copy)
                    v20 = debug.info(2, "f")

                    if v19 or checkStack("indexInstance") then
                        v19 = true
                    end
                end)

                if isMethamethodValid(v20) then
                    local ok, result = _pcall(v20, v17)
                    local ok2, result2 = _pcall(v20)

                    _pcall(v20, v15, "GetChildren")
                    _pcall(v20, v15)
                    _pcall(v20, v17, v15)

                    if not (v19 or v21 or ok2 or ok) then
                        if not t1.indexInstance then
                            t1.indexInstance = { v22, result2, result }
                        end

                        return not compareTables(t1.indexInstance, { v22, result2, result })
                    end
                end

                return true
            end
        }),
        newindexInstance = _table.freeze({
            "kick",
            function() -- line: 291
                -- upvalues: _pcall (copy), _xpcall (copy), compareTables (copy), v15 (copy), t1 (copy), v17 (copy), checkStack (copy), isMethamethodValid (copy)
                local v23 = false
                local v24
                local v25, v26 = _xpcall(function() -- line: 295
                    -- upvalues: v17 (copy)
                    v17.____________ = 5
                end, function() -- line: 297
                    -- upvalues: v23 (ref), v24 (ref), checkStack (copy)
                    v24 = debug.info(2, "f")

                    if v23 or checkStack("newindexInstance") then
                        v23 = true
                    end
                end)

                if isMethamethodValid(v24) then
                    local ok, result = _pcall(v24, v17)
                    local ok2, result2 = _pcall(v24)

                    _pcall(v24, v15, "GetChildren")
                    _pcall(v24, v15)
                    _pcall(v24, v17, v15)
                    _pcall(v24, v17, "AllowThirdPartySales", v15)

                    if not (v23 or v25 or ok2 or ok) then
                        if not t1.newindexInstance then
                            t1.newindexInstance = { v26, result2, result }
                        end

                        return not compareTables(t1.newindexInstance, { v26, result2, result })
                    end
                end

                return true
            end
        }),
        namecallInstance = _table.freeze({
            "kick",
            function() -- line: 323
                -- upvalues: _pcall (copy), _xpcall (copy), v3 (copy), compareTables (copy), v15 (copy), t1 (copy), v17 (copy), checkStack (copy), isMethamethodValid (copy)
                local v27 = false
                local v28
                local v29, v30 = _xpcall(function() -- line: 327
                    -- upvalues: v17 (copy)
                    v17:____________()
                end, function() -- line: 329
                    -- upvalues: v27 (ref), v28 (ref), checkStack (copy)
                    v28 = debug.info(2, "f")

                    if v27 or checkStack("namecallInstance") then
                        v27 = true
                    end
                end)

                if not isMethamethodValid(v28) then
                    return true
                end

                local ok, result = _pcall(v28, v17)
                local ok2, result2 = _pcall(v28)

                _pcall(v28, v15)
                _pcall(v28, v17, v15)

                if v27 or v29 or ok2 or ok then
                    return not v3
                end

                if not t1.namecallInstance then
                    t1.namecallInstance = { v30, result2, result }
                end

                return not compareTables(t1.namecallInstance, { v30, result2, result }) and not v3
            end
        }),
        indexEnum = _table.freeze({
            "kick",
            function() -- line: 353
                -- upvalues: _pcall (copy), _xpcall (copy), _Enum (copy), compareTables (copy), v15 (copy), t1 (copy), checkStack (copy), isMethamethodValid (copy)
                local v31 = false
                local v32
                local v33, v34 = _xpcall(function() -- line: 357
                    -- upvalues: _Enum (copy)
                    local _ = _Enum.HumanoidStateType.____________
                end, function() -- line: 359
                    -- upvalues: v31 (ref), v32 (ref), checkStack (copy)
                    v32 = debug.info(2, "f")

                    if v31 or checkStack("indexEnum") then
                        v31 = true
                    end
                end)

                if isMethamethodValid(v32) then
                    local ok, result = _pcall(v32, _Enum.HumanoidStateType)
                    local ok2, result2 = _pcall(v32)

                    _pcall(v32, v15, "Name")
                    _pcall(v32, v15)
                    _pcall(v32, _Enum.HumanoidStateType, v15)

                    if not (v31 or v33 or ok2 or ok) then
                        if not t1.indexEnum then
                            t1.indexEnum = { v34, result2, result }
                        end

                        return not compareTables(t1.indexEnum, { v34, result2, result })
                    end
                end

                return true
            end
        }),
        namecallEnum = _table.freeze({
            "kick",
            function() -- line: 384
                -- upvalues: _pcall (copy), _xpcall (copy), _Enum (copy), compareTables (copy), v15 (copy), t1 (copy), checkStack (copy), isMethamethodValid (copy)
                local v35 = false
                local v36
                local v37, v38 = _xpcall(function() -- line: 388
                    -- upvalues: _Enum (copy)
                    _Enum.HumanoidStateType:____________()
                end, function() -- line: 390
                    -- upvalues: v35 (ref), v36 (ref), checkStack (copy)
                    v36 = debug.info(2, "f")

                    if v35 or checkStack("namecallEnum") then
                        v35 = true
                    end
                end)

                if isMethamethodValid(v36) then
                    local ok, result = _pcall(v36, _Enum.HumanoidStateType)
                    local ok2, result2 = _pcall(v36)

                    _pcall(v36, v15)
                    _pcall(v36, _Enum.HumanoidStateType, v15)

                    if not (v35 or v37 or ok2 or ok) then
                        if not t1.namecallEnum then
                            t1.namecallEnum = { v38, result2, result }
                        end

                        return not compareTables(t1.namecallEnum, { v38, result2, result })
                    end
                end

                return true
            end
        }),
        eqEnum = _table.freeze({
            "kick",
            function() -- line: 414
                -- upvalues: _Enum (copy)
                return _Enum.HumanoidStateType.Running ~= _Enum.HumanoidStateType.Running
            end
        })
    })
    local v40 = service.UnWrap(_Instance.new("RemoteEvent"))
    local v41 = service.UnWrap(_Instance.new("RemoteFunction"))
    local v42 = service.UnWrap(service.LogService)
    local v43 = _setmetatable({}, {
        __mode = "k"
    })

    service.UnWrap(service.Players).ChildRemoved:Connect(function(p10) -- line: 424
        -- upvalues: v43 (copy)
        if p10:IsA("Player") then
            v43[p10] = true
        end
    end)
    Routine(function() -- line: 430
        -- upvalues: _workspace (copy), _warn (copy), _pcall (copy), _xpcall (copy), _string (copy), service (copy), Disconnect (copy), Kill (copy), LocalPlayer (copy), Kick (copy), v5 (copy), v9 (ref), v10 (ref), v11 (ref), v15 (copy), v17 (copy), v39 (copy), v40 (copy), v41 (copy), v42 (copy), v43 (copy)
        while true do
            local slanf, slanf2, slanf3, slanf4, slanf5, slanf6 = debug.info(v5, "slanf")

            if slanf == v10 and slanf2 == v11 and slanf5 == v9 and slanf3 == 3 and not slanf4 and slanf6 == v5 and v5("_", "_", true) then
                for v44, v45 in v39 do
                    local v46 = v45[1]
                    local ok, result = _pcall(v45[2])

                    if ok and (result == false or result == true) then
                        if result then
                            v5(v46, (("%* detector detected"):format(v44)))
                        end
                    else
                        v5("crash", "Tamper Protection 0xDD42F")
                        task.wait(1)
                        _pcall(Disconnect, "Adonis_0xDD42F")
                        _pcall(Kill, "Adonis_0xDD42F")
                        _pcall(Kick, LocalPlayer, "Adonis_0xDD42F")
                    end
                end

                local v48 = false

                task.spawn(_xpcall, function() -- line: 463
                    -- upvalues: v48 (ref), _workspace (copy), _warn (copy), _pcall (copy), _string (copy), service (copy), LocalPlayer (copy), v5 (copy), v17 (copy), v43 (copy)
                    local v49 = service.UnWrap(LocalPlayer)
                    local v50 = service.UnWrap(_workspace)
                    local ok, result = _pcall(function() -- line: 467
                        -- upvalues: v49 (copy), v50 (copy)
                        v49.Kick(v50, "If this message appears, report it to Adonis maintainers. 0x1")
                    end)
                    local ok2, result2 = _pcall(function() -- line: 470
                        -- upvalues: v50 (copy)
                        v50:Kick("If this message appears, report it to Adonis maintainers. 0x2")
                    end)

                    if ok or result ~= "Expected ':' not '.' calling member function Kick" or ok2 or (_string.match(result2, "^Kick is not a valid member of Workspace \"(.+)\"$") or "") ~= v50:GetFullName() then
                        v5("kick", "Anti kick found! Method 0x3")
                        _warn(ok, result, "|", ok2, result2)
                    end

                    if #service.Players:GetPlayers() > 1 then
                        local Players = service.Players

                        for _, player in service.Players:GetPlayers() do
                            local v51 = service.UnWrap(player)

                            if v51 and not v43[v51] and v51.Parent == Players and v51 ~= v49 then
                                local ok, result = _pcall(v49.Kick, v51, "If this message appears, report it to Adonis maintainers. 0x2")
                                local ok2, result2 = _pcall(function() -- line: 490
                                    -- upvalues: v51 (copy)
                                    v51:Kick("If this message appears, report it to Adonis maintainers. 0x4")
                                end)

                                if ok then
                                    v5("kick", "Anti kick found! Method 0x6")
                                    _warn(ok, result, "|", ok2, result2)
                                elseif result ~= "Cannot kick a non-local Player from a LocalScript" or ok2 or result2 ~= "Cannot kick a non-local Player from a LocalScript" then
                                    v5("kick", "Anti kick found! Method 0x6")
                                    _warn(ok, result, "|", ok2, result2)
                                end
                            end
                        end
                    end

                    local ok3, result3 = _pcall(function() -- line: 508
                        -- upvalues: v49 (copy)
                        v49:KicK("If this message appears, report it to Adonis maintainers. 0x5")
                    end)

                    if ok3 or (_string.match(result3, "^%a+ is not a valid member of Player \"(.+)\"$") or "") ~= v49:GetFullName() then
                        v5("kick", "Anti kick found! Method 0x4")
                    end

                    local ok4, result4 = _pcall(service.UnWrap(v50).GetRealPhysicsFPS, v17)

                    if ok4 or not _string.match(result4, "Expected ':' not '.' calling member function GetRealPhysicsFPS") then
                        v5("kick", "Anti FPS detection found!")
                    end

                    v48 = true
                end, function() -- line: 522
                    -- upvalues: _pcall (copy), Disconnect (copy), Kill (copy), LocalPlayer (copy), Kick (copy), v5 (copy)
                    v5("crash", "Tamper Protection 0x16E68")
                    task.wait(1)
                    _pcall(Disconnect, "Adonis_0x16E68")
                    _pcall(Kill, "Adonis_0x16E68")
                    _pcall(Kick, LocalPlayer, "Adonis_0x16E68")
                end)
                task.spawn(_xpcall, function() -- line: 530
                    -- upvalues: v48 (ref), v5 (copy)
                    task.wait(4)

                    if not v48 then
                        v5("kick", "Anti kick found! Method 0x3")
                    end
                end, function() -- line: 535
                    -- upvalues: _pcall (copy), Disconnect (copy), Kill (copy), LocalPlayer (copy), Kick (copy), v5 (copy)
                    v5("crash", "Tamper Protection 0x7D2B")
                    task.wait(1)
                    _pcall(Disconnect, "Adonis_0x7D2B")
                    _pcall(Kill, "Adonis_0x7D2B")
                    _pcall(Kick, LocalPlayer, "Adonis_0x7D2B")
                end)

                local v52 = false

                task.spawn(_xpcall, function() -- line: 544
                    -- upvalues: v52 (ref), _workspace (copy), _pcall (copy), _string (copy), service (copy), v5 (copy), v15 (copy), v40 (copy), v41 (copy), v42 (copy)
                    local v53 = service.UnWrap(_workspace)
                    local ok, result = _pcall(function() -- line: 549
                        -- upvalues: v42 (copy)
                        v42:getlogHistory()
                    end)
                    local ok2, result2 = _pcall(function() -- line: 552
                        -- upvalues: v53 (copy), v42 (copy)
                        v42.GetLogHistory(v53)
                    end)
                    local ok3, result3 = _pcall(function() -- line: 555
                        -- upvalues: v53 (copy)
                        v53:GetLogHistory()
                    end)

                    if ok
                        or (_string.match(result, "^%a+ is not a valid member of LogService \"(.+)\"$") or "") ~= v42:GetFullName()
                        or ok2
                        or result2 ~= "Expected ':' not '.' calling member function GetLogHistory"
                        or ok3
                        or (_string.match(result3, "^GetLogHistory is not a valid member of Workspace \"(.+)\"$") or "") ~= v53:GetFullName() then
                        v5("kick", "0x7D3C GetLogHistory function hooks detected")
                    end

                    local ok4, result4 = _pcall(function() -- line: 570
                        -- upvalues: v40 (copy)
                        v40:fireserver()
                    end)
                    local ok5, result5 = _pcall(function() -- line: 573
                        -- upvalues: v53 (copy), v40 (copy)
                        v40.FireServer(v53)
                    end)
                    local ok6, result6 = _pcall(function() -- line: 576
                        -- upvalues: v53 (copy)
                        v53:FireServer()
                    end)

                    if ok4
                        or (_string.match(result4, "^%a+ is not a valid member of RemoteEvent \"(.+)\"$") or "") ~= v40:GetFullName()
                        or ok5
                        or result5 ~= "Expected ':' not '.' calling member function FireServer"
                        or ok6
                        or (_string.match(result6, "^FireServer is not a valid member of Workspace \"(.+)\"$") or "") ~= v53:GetFullName() then
                        v5("kick", "FireServer function hooks detected")
                    end

                    _pcall(v40.FireServer, v15, v15)

                    local ok7, result7 = _pcall(function() -- line: 592
                        -- upvalues: v41 (copy)
                        v41:invokeserver()
                    end)
                    local ok8, result8 = _pcall(function() -- line: 595
                        -- upvalues: v53 (copy), v41 (copy)
                        v41.InvokeServer(v53)
                    end)
                    local ok9, result9 = _pcall(function() -- line: 598
                        -- upvalues: v53 (copy)
                        v53:InvokeServer()
                    end)

                    if ok7
                        or (_string.match(result7, "^%a+ is not a valid member of RemoteFunction \"(.+)\"$") or "") ~= v41:GetFullName()
                        or ok8
                        or result8 ~= "Expected ':' not '.' calling member function InvokeServer"
                        or ok9
                        or (_string.match(result9, "^InvokeServer is not a valid member of Workspace \"(.+)\"$") or "") ~= v53:GetFullName() then
                        v5("kick", "InvokeServer function hooks detected")
                    end

                    _pcall(v41.InvokeServer, v15, v40)
                    v52 = true
                end, function() -- line: 613
                    -- upvalues: _pcall (copy), Disconnect (copy), Kill (copy), LocalPlayer (copy), Kick (copy), v5 (copy)
                    v5("crash", "Tamper Protection 0xB3EB")
                    task.wait(1)
                    _pcall(Disconnect, "Adonis_0xB3EB")
                    _pcall(Kill, "Adonis_0xB3EB")
                    _pcall(Kick, LocalPlayer, "Adonis_0xB3EB")
                end)
                task.spawn(_xpcall, function() -- line: 621
                    -- upvalues: v52 (ref), v5 (copy)
                    task.wait(4)

                    if not v52 then
                        v5("kick", "Remote and/or logservice spoofcheck failed")
                    end
                end, function() -- line: 626
                    -- upvalues: _pcall (copy), Disconnect (copy), Kill (copy), LocalPlayer (copy), Kick (copy), v5 (copy)
                    v5("crash", "Tamper Protection 0x33E0")
                    task.wait(1)
                    _pcall(Disconnect, "Adonis_0x33E0")
                    _pcall(Kill, "Adonis_0x33E0")
                    _pcall(Kick, LocalPlayer, "Adonis_0x33E0")
                end)
                task.wait(5)
                continue
            end

            break
        end

        while true do
        end
    end)

    _table = function(p11, p12) -- line: 639
        -- upvalues: v2 (ref), service (copy)
        if v2.Detectors[p11] and service.NetworkClient then
            v2.Detectors[p11](p12)
        end
    end

    local t3 = {}

    freeze = service.ReadOnly

    local t2 = {
        Init = Init,
        RunLast = RunLast,
        RunAfterLoaded = RunAfterLoaded,
        Launch = _table,
        Detected = v5,
        Detectors = service.ReadOnly(_setmetatable({}, {
            __index = t3
        }), false, true)
    }

    function t2.AddDetector(p13, p14) -- line: 655
        -- upvalues: t3 (copy)
        if not t3[p13] then
            t3[p13] = p14
        end
    end

    function t2.RLocked(p15) -- line: 661
        -- upvalues: _pcall (copy)
        return not _pcall(function() -- line: 662
            -- upvalues: p15 (copy)
            return p15.GetFullName(p15)
        end)
    end

    v2 = freeze(t2, {
        Init = true,
        RunLast = true,
        RunAfterLoaded = true
    }, true)
    client.Anti = v2
    _table = service.MetaFunc
    freeze = _table(service.TrackTask)

    local v54 = _table(_pcall)
    local v55 = _table(task.wait)

    _table(_time)
    freeze("Thread: TableCheck", _table(function() -- line: 677
        -- upvalues: _coroutine (copy), v2 (ref), client (copy), Core (copy), Remote (copy), Functions (copy), Disconnect (copy), Send (copy), Get (copy), Kill (copy), LocalPlayer (copy), Kick (copy), v5 (copy), v54 (copy), v55 (copy)
        while v55(1) do
            local v56, v57, v58, v59, v60, v61, v62, v63, v64, v65 = _coroutine.resume(_coroutine.create(function() -- line: 679
                -- upvalues: client (copy)
                return client.Core, client.Remote, client.Functions, client.Anti, client.Remote.Send, client.Remote.Get, client.Anti.Detected, client.Disconnect, client.Kill
            end))

            if not v56
                or v57 ~= Core
                or v58 ~= Remote
                or v59 ~= Functions
                or v60 ~= v2
                or v61 ~= Send
                or v62 ~= Get
                or v63 ~= v5
                or v64 ~= Disconnect
                or v65 ~= Kill then
                v54(v5, "crash", "Tamper Protection 0x273A")
                v55(1)
                v54(Disconnect, "Adonis_0x273A")
                v54(Kill, "Adonis_0x273A")
                v54(Kick, LocalPlayer, "Adonis_0x273A")
            end
        end
    end))
end
