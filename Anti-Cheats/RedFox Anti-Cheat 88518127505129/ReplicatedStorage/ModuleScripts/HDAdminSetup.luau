-- Path: ReplicatedStorage.HDAdminSetup
-- https://lua.expert

local t1 = {
    GetClientFolder = function(_) -- GetClientFolder | line: 3
        return (game:GetService("ReplicatedStorage"):WaitForChild("HDAdminHDClient", 30))
    end
}

function t1.GetMain(_, p3) -- line: 7
    -- upvalues: t1 (copy)
    local MainFramework = require(t1:GetClientFolder():WaitForChild("SharedModules", 30).MainFramework)

    if p3 ~= true then
        MainFramework = MainFramework:CheckInitialized()
    end

    return MainFramework
end

return t1
