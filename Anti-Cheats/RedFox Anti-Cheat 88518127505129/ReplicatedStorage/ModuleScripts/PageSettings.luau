-- Path: ReplicatedStorage.HDAdminHDClient.Modules.GUIs.PageSettings
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local t2 = {
    custom = HDAdminMain.gui.MainFrame.Pages.Settings.Custom
}
local AppThemes = HDAdminMain.settings.AppThemes
local v1 = 6.1 / #AppThemes
local v2 = t2.custom["AB ThemeSelection"]
local v3 = true

local function updateThemeSelection(p1, p2) -- line: 23
    -- upvalues: HDAdminMain (copy), AppThemes (copy), v2 (copy)
    local v4 = p1
    local v5 = p2

    if p1 == nil then
        for _, v6 in pairs(AppThemes) do
            if v6[1] == HDAdminMain.pdata.AppTheme then
                v4 = v6[1]
                v5 = v6[2]
                break
            end

            v4 = p1
            v5 = p2
        end
    end

    if not v4 then
        return
    end

    local t3 = {}

    for _, descendant in pairs(HDAdminMain.gui:GetDescendants()) do
        if descendant:IsA("BoolValue") and descendant.Name == "Theme" then
            table.insert(t3, descendant.Parent)
        end
    end

    for _, v7 in pairs(t3) do
        local v8 = v5

        if v7.Theme.Value then
            local v9, v10, v11 = Color3.toHSV(v5)

            v8 = Color3.fromHSV(v9, v10, v11 * 1.35)
        end

        if v7:IsA("TextLabel") then
            local v12, v13, v14 = Color3.toHSV(v5)

            v8 = Color3.fromHSV(v12, v13, v14 * 2)
            v7.TextColor3 = v8
        else
            v7.BackgroundColor3 = v8
        end

        if v7:IsA("ImageButton") or v7:IsA("ImageLabel") then
            v7.ImageColor3 = v8
        end
    end

    for _, child in pairs(v2:GetChildren()) do
        if child:IsA("TextButton") then
            if child.Name == v4 then
                child.BorderSizePixel = 1
            else
                child.BorderSizePixel = 0
            end
        end
    end
end

for _, v15 in pairs(AppThemes) do
    local v16 = v15[1]
    local v17 = v15[2]
    local clone = v2.ThemeTemplate:Clone()

    clone.Name = v16
    clone.UIAspectRatioConstraint.AspectRatio = v1
    clone.BackgroundColor3 = v17
    clone.MouseButton1Down:Connect(function() -- line: 75
        -- upvalues: HDAdminMain (copy), v3 (ref), updateThemeSelection (copy), v16 (copy), v17 (copy)
        if not v3 then
            return
        end

        v3 = false
        HDAdminMain.signals.ChangeSetting:InvokeServer({
            "AppTheme",
            v16
        })
        updateThemeSelection(v16, v17)
        v3 = true
    end)
    clone.Visible = true
    clone.Parent = v2
end

local function updateSettings() -- line: 99
    -- upvalues: HDAdminMain (copy), t2 (copy), updateThemeSelection (copy)
    for _, child in pairs(t2.custom:GetChildren()) do
        local v18 = string.sub(child.Name, 5)

        if child:FindFirstChild("SettingValue") then
            child.SettingName.TextLabel.Text = v18 .. ":"

            local v19 = HDAdminMain.pdata[v18]

            child.SettingValue.TextBox.Text = tostring(v19)

            local v20, v21

            if string.sub(v18, 1, 5) == "Error" then
                v20 = "Error"
                v21 = 6
            elseif string.sub(v18, 1, 6) == "Notice" then
                v20 = "Notice"
                v21 = 7
            end

            if v20 then
                local v22 = HDAdminMain.audio[v20]
                local v23 = string.sub(v18, v21)

                if v23 == "SoundId" then
                    v19 = "rbxassetid://" .. v19
                end

                v22[v23] = v19
            end
        end
    end

    updateThemeSelection()
end

for _, child in pairs(t2.custom:GetChildren()) do
    local v24 = string.sub(child.Name, 5)

    if child:FindFirstChild("SettingValue") then
        local v25 = true
        local TextBox, TextLabel = child.SettingValue.TextBox, child.SettingValue.TextLabel

        child.SettingValue.TextBox.FocusLost:connect(function(_) -- line: 133
            -- upvalues: HDAdminMain (copy), updateSettings (copy), child (copy), v24 (copy), v25 (ref), TextBox (copy), TextLabel (copy)
            if not v25 then
                return
            end

            local Text = child.SettingValue.TextBox.Text

            v25 = false
            TextBox.Visible = false
            TextLabel.Visible = true
            TextLabel.Text = "Loading..."

            local v26 = HDAdminMain.signals.ChangeSetting:InvokeServer({ v24, Text })

            task.wait(0.1)

            if v26 == "Success" then
                updateSettings()

                local v27 = string.sub(v24, 1, 5)

                if v27 == "Error" or v27 == "Alert" then
                    if v24 == "Prefix" then
                        HDAdminMain:GetModule("PageCommands"):CreateCommands()
                    end

                    local v28 = "Successfully changed '" .. v24 .. "' to '" .. Text .. "'"

                    if v27 == "Alert" then
                        HDAdminMain:GetModule("cf"):CreateNewCommandMenu("settings", {
                            "Settings Alert",
                            v28
                        }, 8, true)
                    else
                        HDAdminMain:GetModule("Notices"):Notice(v27, "Settings", v28)
                    end
                else
                    v27 = "Notice"

                    if v24 == "Prefix" then
                        HDAdminMain:GetModule("PageCommands"):CreateCommands()
                    end

                    local v29 = "Successfully changed '" .. v24 .. "' to '" .. Text .. "'"

                    HDAdminMain:GetModule("Notices"):Notice(v27, "Settings", v29)
                end
            else
                TextLabel.Text = v26
                wait(1)
            end

            TextBox.Visible = true
            TextLabel.Visible = false
            child.SettingValue.TextBox.Text = tostring(HDAdminMain.pdata[v24])
            v25 = true
        end)
    end
end

updateSettings()

local v31 = t2.custom["AX Restore"]
local Loading = v31.Loading
local n1 = 0

v31.MouseButton1Down:Connect(function() -- line: 176
    -- upvalues: HDAdminMain (copy), updateSettings (copy), v31 (copy), Loading (copy), n1 (ref)
    if not (n1 < 2) then
        return
    end

    local v32, v33, v34 = Color3.toHSV(v31.BackgroundColor3)

    Loading.BackgroundColor3 = Color3.fromHSV(v32, v33, v34 * 0.5)
    Loading.Visible = true

    if n1 == 0 then
        n1 = 1
        Loading.Blocker.Visible = false
        Loading.TextLabel.Text = "Confirm?"
        wait(1)
    elseif n1 == 1 then
        n1 = 2
        Loading.Blocker.Visible = true
        Loading.TextLabel.Text = "Loading..."

        local v35 = HDAdminMain.signals.RestoreDefaultSettings:InvokeServer()

        if v35 == "Success" then
            updateSettings()
            HDAdminMain:GetModule("PageCommands"):CreateCommands()

            local RestoreDefaultSettings = HDAdminMain:GetModule("cf"):FormatNotice("RestoreDefaultSettings")

            HDAdminMain:GetModule("Notices"):Notice("Notice", RestoreDefaultSettings[1], RestoreDefaultSettings[2])
        else
            v31.TextLabel.Text = v35
        end

        wait(1)
    end

    n1 = 0
    Loading.Visible = false
    Loading.Blocker.Visible = false
end)

local v36, v37 = t2.custom["AA Space"], t2.custom["AZ Space"]

t2.custom.CanvasSize = UDim2.new(0, 0, 0, v37.AbsolutePosition.Y - v36.AbsolutePosition.Y + v37.AbsoluteSize.Y * 1)

return t1
