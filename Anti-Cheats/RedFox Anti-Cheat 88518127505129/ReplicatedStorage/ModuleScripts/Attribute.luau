-- Path: ReplicatedStorage.HDAdminHDClient.Assets.Icon.Attribute
-- https://lua.expert

task.defer(function() -- line: 21
    local RunService = game:GetService("RunService")
    local VERSION = require(script.Parent.VERSION)
    local v1 = VERSION.getAppVersion()

    VERSION.getLatestVersion()

    local _ = not VERSION.isUpToDate()

    if not RunService:IsStudio() then
        print((("🍍 Running TopbarPlus %* by @ForeverHD & HD Admin"):format(v1)))
    end
end)

return {}
