-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.SharedAPI
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain

return {
    GetRankName = function(_, p2) -- GetRankName | line: 12
        -- upvalues: HDAdminMain (copy)
        return (HDAdminMain:GetModule("cf"):GetRankName(p2))
    end,
    GetRankId = function(_, p4) -- GetRankId | line: 16
        -- upvalues: HDAdminMain (copy)
        return (HDAdminMain:GetModule("cf"):GetRankId(p4))
    end,
    Notice = function(_, p6, p7) -- Notice | line: 20
        -- upvalues: HDAdminMain (copy)
        local player = HDAdminMain.player

        if not player then
            HDAdminMain:GetModule("cf"):Notice(p6, "Game Notice", p7)
        end

        if (not player or p7) and player then
            HDAdminMain:GetModule("Notices"):Notice("Notice", "Game Notice", p7)
        end
    end,
    Error = function(_, p9, p10) -- Error | line: 30
        -- upvalues: HDAdminMain (copy)
        local player = HDAdminMain.player

        if not player then
            HDAdminMain.signals.Error:FireClient(p9, {
                "Game Notice",
                p10
            })
        end

        if (not player or p10) and player then
            HDAdminMain:GetModule("Notices"):Notice("Error", "Game Notice", p10)
        end
    end
}
