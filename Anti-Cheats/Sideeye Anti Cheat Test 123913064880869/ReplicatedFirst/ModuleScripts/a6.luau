-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.a6
-- https://lua.expert

local LogService = game:GetService("LogService")
local ScriptContext = game:GetService("ScriptContext")
local u5 = require(script.Parent.Parent.Shared.u5)
local t1 = {}

function t1.scan(p1, p2) -- line: 7
    -- upvalues: u5 (copy)
    local EnvironmentScan = p2.Detections.EnvironmentScan

    if not (EnvironmentScan and EnvironmentScan.Enabled) then
        return
    end

    local _getfenv = getfenv
    local ok, result = pcall(_getfenv, 0)

    for v1, v2 in ipairs(EnvironmentScan.Keys) do
        local v3 = rawget(_G, v2) ~= nil or rawget(shared, v2) ~= nil

        if not v3 and ok and type(result) == "table" then
            local function v4() -- line: 15
                -- upvalues: result (copy), v2 (copy)
                return result[v2]
            end

            local ok, result2 = pcall(v4)

            v3 = ok and result2 ~= nil
        end

        if v3 then
            p1[#p1 + 1] = {
                u5.CODES.ENV,
                v1
            }
        end
    end
end

local function consoleSig(p3) -- line: 27
    if type(p3) ~= "string" then
        return nil
    end

    local v5 = string.match(p3, "^(CoreGui%.%d+)%.") or string.match(p3, "[%s'%[%]](CoreGui%.%d+)%.")

    if not v5 then
        return nil
    end

    if string.find(p3, v5 .. ".Loadstring", 1, true) or string.find(p3, v5 .. ".loadstring", 1, true) then
        return 2, v5
    end

    return 1, v5
end

local function excerpt(p4) -- line: 43
    local v6 = #p4
    local n1 = 1

    for i = v6, 1, -1 do
        if p4[i].kind == Enum.MessageType.MessageError then
            n1 = i
            break
        end
    end

    local t2 = {}

    for i = n1, #p4 do
        t2[#t2 + 1] = p4[i].msg

        if p4[i].msg == "Stack End" then
            break
        end
    end

    return table.concat(t2, "\n")
end

local function watchConsole(p5) -- line: 61
    -- upvalues: LogService (copy), ScriptContext (copy), u5 (copy), consoleSig (copy), excerpt (copy)
    local t3 = {}
    local t4 = {}

    local function fire(p6, p7, p8) -- line: 65
        -- upvalues: p5 (copy), u5 (copy)
        p5(u5.CODES.CON, p6, string.sub(p8, 1, u5.EXTRA_MAX), "CON:" .. p7)
    end

    local function onLine(p9, p10) -- line: 69
        -- upvalues: t3 (copy), t4 (copy), fire (copy), consoleSig (copy), excerpt (copy)
        if type(p9) ~= "string" then
            return
        end

        t3[#t3 + 1] = {
            msg = p9,
            kind = p10
        }

        if #t3 > 24 then
            table.remove(t3, 1)
        end

        local v7, v8 = consoleSig(p9)

        if v7 and not t4[v8] then
            t4[v8] = true
            task.delay(0.35, function() -- line: 82
                -- upvalues: p9 (copy), v7 (copy), v8 (copy), t3 (copy), fire (copy), excerpt (copy)
                local v9 = excerpt(t3)

                if not string.find(v9, v8, 1, true) then
                    v9 = p9
                end

                fire(v7, v8, v9)
            end)
        end
    end

    local function v10() -- line: 91
        -- upvalues: onLine (copy), LogService (copy)
        for _, v11 in ipairs(LogService:GetLogHistory()) do
            onLine(v11.message, v11.messageType)
        end
    end

    pcall(v10)

    local function v12() -- line: 96
        -- upvalues: onLine (copy), LogService (copy)
        LogService.MessageOut:Connect(onLine)
    end

    pcall(v12)

    local function v13() -- line: 99
        -- upvalues: t4 (copy), fire (copy), ScriptContext (copy), consoleSig (copy)
        ScriptContext.Error:Connect(function(p11, p12) -- line: 100
            -- upvalues: t4 (copy), fire (copy), consoleSig (copy)
            local v16 = tostring(p11) .. "\n" .. tostring(p12 or "")
            local v17, v18 = consoleSig(v16)

            if v17 and not t4[v18] then
                t4[v18] = true
                fire(v17, v18, v16)
            end
        end)
    end

    pcall(v13)
end

local function className(p13) -- line: 111
    local function v19() -- line: 112
        -- upvalues: p13 (copy)
        return p13.ClassName
    end

    local ok, result = pcall(v19)

    if not ok or not result then
        result = nil
    end

    return result
end

function t1.watch(p14, p15) -- line: 118
    -- upvalues: u5 (copy), watchConsole (copy), className (copy)
    local Detections = p15.Detections
    local t5 = {}

    for v20, v21 in ipairs(p15.Services) do
        t5[v21.Name] = v20
    end

    local v22 = Detections.SaveInstance and Detections.SaveInstance.Enabled
    local v23 = Detections.ExecutorService and Detections.ExecutorService.Enabled
    local n2 = 0
    local elapsed = os.clock()

    local function checkSaveInstanceGlobals() -- line: 128
        -- upvalues: p14 (copy), v22 (copy), u5 (copy)
        if not v22 then
            return
        end

        local t6 = {
            "saveinstance",
            "save_instance",
            "saveplace",
            "SaveInstance",
            "saveInstance",
            "syn.saveinstance"
        }

        for _, v24 in ipairs(t6) do
            if rawget(_G, v24) ~= nil or rawget(shared, v24) ~= nil then
                p14(u5.CODES.SVC, 1, v24)

                return true
            end

            local _getfenv = getfenv
            local ok, result = pcall(_getfenv, 0)

            if ok and type(result) == "table" and rawget(result, v24) ~= nil then
                p14(u5.CODES.SVC, 1, v24)

                return true
            end
        end

        return false
    end

    if v22 then
        task.spawn(function() -- line: 148
            -- upvalues: checkSaveInstanceGlobals (copy)
            while true do
                checkSaveInstanceGlobals()
                task.wait(2.5)
            end
        end)
    end

    local function churn(p16) -- line: 156
        -- upvalues: p14 (copy), t5 (copy), n2 (ref), elapsed (ref), v22 (copy), v23 (copy), u5 (copy), className (copy)
        local v25 = className(p16)

        if v25 then
            if v22 and (v25 == "ReflectionService" or v25 == "UGCValidationService") then
                p14(u5.CODES.SVC, 100, v25)
            elseif v23 and t5[v25] then
                if os.clock() - elapsed > 10 then
                    local elapsed2 = os.clock()

                    n2 = 0
                    elapsed = elapsed2
                end

                n2 += 1

                if n2 == 3 then
                    p14(u5.CODES.EXEC, 200)
                end
            end
        end
    end

    game.ChildAdded:Connect(function(p17) -- line: 177
        -- upvalues: churn (copy)
        churn(p17)
    end)
    game.ChildRemoved:Connect(churn)

    local ConsoleSignature = Detections.ConsoleSignature

    if ConsoleSignature and ConsoleSignature.Enabled then
        watchConsole(p14)
    end
end

return table.freeze(t1)
