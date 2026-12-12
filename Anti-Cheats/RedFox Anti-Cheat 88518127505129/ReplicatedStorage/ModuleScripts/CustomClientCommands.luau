-- Path: ReplicatedStorage.HDAdminHDClient.Modules.CustomClientCommands
-- https://lua.expert

local _ = _G.HDAdminMain
local t1 = {
    example2 = {
        Function = function(_, _) -- Function | line: 11
            print("HELLO (Client)")
        end,
        UnFunction = function(_, _) -- UnFunction | line: 14
            print("GOODBYE (Client)")
        end
    }
}

for v1, v2 in pairs(t1) do
    v2.Name = v1
end

return t1
