-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.VerifyUtil
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain
local t1 = {
    KEY_MAX_CHARACTERS = 32
}

function t1.isWithinMaxSize(p1, p2) -- line: 13
    -- upvalues: t1 (copy)
    p2 = p2 or t1.KEY_MAX_CHARACTERS

    return not not t1.processMaxSize(p1, p2)
end

function t1.isDataStoreSafe(p3) -- line: 23
    -- upvalues: HDAdminMain (copy)
    local v2 = typeof(p3)

    if (v2 == "string" or v2 == "number") and utf8.len(p3) then
        return HDAdminMain:GetModule("Demojify").process(p3) == p3
    end

    return false
end

function t1.isStringSafe(p4) -- line: 41
    -- upvalues: t1 (copy)
    if typeof(p4) == "string" then
        return t1.isDatastoreSafe(p4)
    end

    return false
end

function t1.processKey(p5) -- line: 49
    -- upvalues: t1 (copy)
    local v3 = tostring(p5)
    local v4 = typeof(p5)

    if v3 ~= "nil" and (v4 == "string" or v4 == "number") and #v3 <= t1.KEY_MAX_CHARACTERS and t1.isStringSafe(v3) then
        return v3
    end
end

function t1.processMaxSize(p6, p7) -- line: 60
    -- upvalues: HDAdminMain (copy), t1 (copy)
    p7 = p7 or t1.KEY_MAX_CHARACTERS * 2

    local function v6() -- line: 62
        -- upvalues: p6 (copy), HDAdminMain (copy)
        return HDAdminMain.HttpService:JSONEncode(p6)
    end

    local ok, result = pcall(v6)

    if ok and result and #result <= p7 then
        return p6
    end
end

function t1.processBool(p8) -- line: 70
    return p8 == true
end

function t1.processNumber(p9) -- line: 78
    -- upvalues: HDAdminMain (copy)
    if not tonumber(p9) then
        return
    end

    local v7 = tonumber(p9)
    local v8 = HDAdminMain.modules.DataUtil.round(v7, 4)

    if v8 > 1E+10 then
        v8 = 1E+10
    end

    return v8
end

function t1.processInstance(p10, p11) -- line: 91
    if typeof(p10) == "Instance" then
        if p10.ClassName == p11 then
            return p10
        end

        p10:Destroy()
    end
end

function t1.processTable(p12, p13) -- line: 101
    -- upvalues: HDAdminMain (copy), t1 (copy)
    local function scan(p14) -- line: 102
        -- upvalues: scan (copy), HDAdminMain (copy), t1 (copy)
        if typeof(p14) ~= "table" then
            return {}
        end

        for v9, v10 in pairs(p14) do
            local v11 = t1.processKey(v9)

            p14[v9] = nil

            if v11 and HDAdminMain.modules.Serializer.isValid(v10) then
                p14[v11] = v10

                if typeof(v10) == "table" then
                    scan(v10)
                end
            end
        end

        return p14
    end

    local v12 = scan(p12)

    if not p13 or t1.isWithinMaxSize(v12, p13) then
        return v12
    end
end

function t1.processColorOnlyTable(p15) -- line: 133
    -- upvalues: t1 (copy)
    local t2 = {}

    local function checkTable(p16, p17) -- line: 138
        -- upvalues: checkTable (copy), t1 (copy)
        for v13, v14 in pairs(p16) do
            local v15 = t1.processKey(v13)
            local v16 = typeof(v14)

            if v15 ~= nil then
                if v16 == "table" then
                    local t3 = {}

                    checkTable(v14, t3)
                    p17[v15] = t3
                elseif v16 == "Color3" then
                    p17[v15] = v14
                end
            end
        end
    end

    checkTable(p15, t2)

    return t2
end

return t1
