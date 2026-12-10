wait(0.1)
script.Parent = game:GetService("PhysicsService")
local v_u_1 = getfenv(0)

setfenv(0, (setmetatable({}, {
    ["__index"] = function(_, p6)
        print(1)
        local v7 = debug.info(2, "s")
        local v8 = script
        if v7 == tostring(v8:GetFullName()) then
            print("Non synapse called btw")
        else
            print("Synapse called the getsenv EWW")
        end
        return v8
    end,
    ["__metatable"] = "[C]"
})))

print(getsenv(script))


--[[local function v_u_5()
    for v2 = 1, 10 do
        local v3, v4 = pcall(getfenv, v2)
        if v3 and v4.messagebox then
            v4.messagebox("Fatal error has occured", "Synapse", 0)
        end
    end
    while true do

    end
end]]

--[[local v_u_9 = Instance.new("RemoteEvent", game:GetService("BadgeService"))
spawn(function()
    while wait(1) do
        xpcall(function()
            if debug.info(30000, "f") then
                game:GetService("Workspace")
                local _ = game.Workspace
                v_u_9.FireServer(v_u_9)
            else
                debug.info(1, "f")()
            end
        end, function()
            local v_u_10 = debug.info(3, "f")
            xpcall(function()
                v_u_10()
            end, function()
                while true do

                end
            end)
        end)
    end
end)]]