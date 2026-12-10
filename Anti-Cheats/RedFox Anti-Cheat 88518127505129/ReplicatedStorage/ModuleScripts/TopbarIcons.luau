-- Path: ReplicatedStorage.HDAdminHDClient.Modules.GUIs.TopbarIcons
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain
local _ = HDAdminMain.playerGui
local HDAdmin = game:GetService("ReplicatedStorage"):FindFirstChild("HDAdmin")
local v1 = HDAdmin and HDAdmin:FindFirstChild("Topbar+")

if v1 then
    local IconController = require(v1.IconController)
    local v2 = IconController:createIcon("HDAdmin", 4882428756, 0)

    v2:setToggleMenu(HDAdminMain.gui.MainFrame)

    return {
        Dashboard = v2,
        Commands = IconController:createIcon("HDCommands", 81506631564371, 0)
    }
end

local Icon = HDAdminMain.client.Assets.Icon
local MainFrame = HDAdminMain.gui.MainFrame
local Icon2 = require(Icon)

return {
    Dashboard = Icon2.new():setImage(139559302589584, "deselected"):setImage(90888779036359, "selected"):setImageScale(0.45, "deselected"):setImageScale(0.45, "selected"):bindToggleItem(MainFrame):setOrder(0):setEnabled(false),
    Commands = Icon2.new():setImage(81506631564371, "deselected"):setImage(111054392340110, "selected"):setImageScale(0.55, "deselected"):setImageScale(0.55, "selected"):bindEvent("selected", function() -- line: 39
        -- upvalues: HDAdminMain (copy), MainFrame (copy)
        task.defer(function() -- line: 40
            -- upvalues: HDAdminMain (copy), MainFrame (copy)
            MainFrame.Visible = true
            HDAdminMain:GetModule("GUIs"):ShowSpecificPage("Commands", "Commands", true, nil, true)
        end)
    end):bindEvent("deselected", function() -- line: 45
        -- upvalues: MainFrame (copy)
        MainFrame.Visible = false
    end):setOrder(0):setEnabled(false)
}
