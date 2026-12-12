-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.VERSION
-- https://lua.expert

local _ = _G.HDAdminMain
local t1 = {
    appVersion = "v1.32.0",
    latestVersion = nil
}

function t1.getLatestVersion() -- line: 15
    -- upvalues: t1 (copy)
    local latestVersion = t1.latestVersion

    if latestVersion then
        return latestVersion
    end

    local result

    while true do
        local function v1() -- line: 23
            return game:GetService("MarketplaceService"):GetProductInfo(79941590401581)
        end

        local ok

        ok, result = pcall(v1)

        if not ok then
            task.wait(1)
            continue
        end

        if result then
            break
        end

        task.wait(1)
    end

    local Name = result.Name
    local v2 = string.match(Name, "^HD Admin (.*)$")
    local v3 = v2 and v2:gsub("%s+", "")

    t1.latestVersion = v3

    return v3
end

function t1.getAppVersion() -- line: 40
    -- upvalues: t1 (copy)
    return t1.appVersion
end

function t1.isUpToDate() -- line: 44
    -- upvalues: t1 (copy)
    local v4 = t1.getLatestVersion()
    local v5 = t1.getAppVersion()

    return v4 ~= nil and v4 == v5
end

return t1
