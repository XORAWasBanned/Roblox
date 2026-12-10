-- Path: ReplicatedStorage.HDAdminHDClient.Modules.ClientAPI
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain

return {
    SetTopbarTransparency = function(_, p2) -- SetTopbarTransparency | line: 17
        local _ = tonumber(p2) or 0.5
    end,
    SetTopbarEnabled = function(_, p4) -- SetTopbarEnabled | line: 22
        -- upvalues: HDAdminMain (copy)
        local v1 = type(p4) ~= "boolean" or p4
        local Dashboard = HDAdminMain:GetModule("TopbarIcons").Dashboard

        if Dashboard then
            Dashboard:setEnabled(v1)
        end
    end,
    GetDashboardIcon = function(_) -- GetDashboardIcon | line: 35
        -- upvalues: HDAdminMain (copy)
        return HDAdminMain:GetModule("TopbarIcons").Dashboard
    end
}
