-- Path: ReplicatedStorage.HDAdminHDClient.Modules.GUIs.ScreenAdapter
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local n1 = 0
local t2 = {
    [HDAdminMain.gui.MainFrame] = 0.78,
    [HDAdminMain.gui.MenuTemplates.Template5] = 0.78,
    [HDAdminMain.gui.MenuTemplates.Template6] = 0.78,
    [HDAdminMain.gui.MenuTemplates.Template7] = 0.78,
    [HDAdminMain.gui.MenuTemplates.Template9] = 0.78,
    [HDAdminMain.gui.MenuTemplates.Template10] = 1.17,
    [HDAdminMain.gui.MenuTemplates.Template11] = 1.17,
    [HDAdminMain.gui.MenuTemplates.Template12] = 0.78,
    [HDAdminMain.gui.MenuTemplates.Template16] = 0.78
}
local _ = {
    Phone = 0.9,
    PhoneVertical = 0.5,
    Tablet = 0.7,
    TabletVertical = 0.6,
    Computer = 0.6
}

local function updateUIs() -- line: 35
    -- upvalues: HDAdminMain (copy), t2 (copy)
    local _ = HDAdminMain.gui.Parent
    local v1 = HDAdminMain.gui.AbsoluteSize.Y > HDAdminMain.gui.AbsoluteSize.X
    local v2 = HDAdminMain.device == "Mobile"
    local v3 = v1 and v2
    local v4 = if not v2 then 0.6
        elseif HDAdminMain.tablet then if v1 then 0.6 else 0.7
        elseif v1 then 0.5
        else 0.9

    for v5, v6 in pairs(t2) do
        local v7 = if v6 > 1 then v4 / 1.5 else v4

        v5.Position = UDim2.new(0, 0, (1 - v7) / 2, 0)
        v5.Size = UDim2.new(0, 0, v7, 0)

        local v8 = v5.AbsoluteSize.Y * v6
        local CustomYScalePos = v5:GetAttribute("CustomYScalePos")
        local v9 = not v3 and CustomYScalePos or 0.5

        v5.Position = UDim2.new(v9, -v8 / 2, v5.Position.Y.Scale, v5.Position.Y.Offset)
        v5.Size = UDim2.new(0, v8, v5.Size.Y.Scale, v5.Size.Y.Offset)
    end
end

local function screenChanged() -- line: 69
    -- upvalues: HDAdminMain (copy), n1 (ref), updateUIs (copy)
    n1 += 1
    wait(0.5)
    n1 -= 1

    if n1 == 0 then
        updateUIs()
        HDAdminMain:GetModule("PageAbout"):CreateCredits()
    end
end

HDAdminMain.gui.Changed:Connect(function(p1) -- line: 84
    -- upvalues: HDAdminMain (copy), n1 (ref), updateUIs (copy)
    if p1 ~= "AbsoluteSize" then
        return
    end

    n1 += 1
    wait(0.5)
    n1 -= 1

    if n1 == 0 then
        updateUIs()
        HDAdminMain:GetModule("PageAbout"):CreateCredits()
    end
end)
updateUIs()

return t1
