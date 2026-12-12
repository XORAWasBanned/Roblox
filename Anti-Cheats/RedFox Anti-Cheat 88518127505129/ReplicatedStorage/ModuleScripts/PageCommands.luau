-- Path: ReplicatedStorage.HDAdminHDClient.Modules.GUIs.PageCommands
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local Pages = HDAdminMain.gui.MainFrame.Pages
local Commands = Pages.Commands
local t2 = {
    commands = Commands.Commands,
    morphs = Commands.Morphs,
    details = Pages.About.Details
}
local TemplateOne, TemplateTwo, TemplateGamepass = t2.commands.TemplateOne, t2.commands.TemplateTwo, t2.commands.TemplateGamepass
local Template = t2.morphs.Template
local t3 = {
    "Aliases",
    "Undo",
    "Desc",
    "Rank",
    "Loop",
    "Tags"
}
local t4 = {
    "Aliases",
    "UnFunction",
    "Description",
    "Rank",
    "Loopable",
    "Tags",
    "Contributors"
}
local Frame = Commands.SearchBar.Frame
local TextBox, CancelButton = Frame.TextBox, Frame.CancelButton

local function searchUpdated() -- line: 31
    -- upvalues: t1 (copy), t2 (copy)
    task.spawn(function() -- line: 32
        -- upvalues: t1 (copy), t2 (copy)
        local commands = t2.commands

        t1["Create" .. commands.Name]()
        commands.CanvasPosition = Vector2.new(0, 0)
    end)
end

local function textChanged() -- line: 39
    -- upvalues: TextBox (copy), CancelButton (copy)
    local Text = TextBox.Text

    CancelButton.Visible = Text ~= "" and Text ~= " "
end

CancelButton.MouseButton1Click:Connect(function() -- line: 43
    -- upvalues: t1 (copy), t2 (copy), TextBox (copy), CancelButton (copy)
    TextBox.Text = ""

    local Text = TextBox.Text

    CancelButton.Visible = Text ~= "" and Text ~= " "
    task.spawn(function() -- line: 32
        -- upvalues: t1 (copy), t2 (copy)
        local commands = t2.commands

        t1["Create" .. commands.Name]()
        commands.CanvasPosition = Vector2.new(0, 0)
    end)
end)
TextBox:GetPropertyChangedSignal("Text"):Connect(textChanged)
TextBox.FocusLost:Connect(function(p1) -- line: 49
    -- upvalues: t1 (copy), t2 (copy)
    if not p1 then
        task.wait(0.1)
    end

    task.spawn(function() -- line: 32
        -- upvalues: t1 (copy), t2 (copy)
        local commands = t2.commands

        t1["Create" .. commands.Name]()
        commands.CanvasPosition = Vector2.new(0, 0)
    end)
end)

function t1.SetSearchText(_, p3) -- line: 55
    -- upvalues: t1 (copy), t2 (copy), TextBox (copy), CancelButton (copy)
    TextBox.Text = p3

    local Text = TextBox.Text

    CancelButton.Visible = Text ~= "" and Text ~= " "
    task.spawn(function() -- line: 32
        -- upvalues: t1 (copy), t2 (copy)
        local commands = t2.commands

        t1["Create" .. commands.Name]()
        commands.CanvasPosition = Vector2.new(0, 0)
    end)
end

function t1.GetSearchText(_, _) -- line: 60
    -- upvalues: TextBox (copy)
    return TextBox.Text
end

function t1.GetCommandTemplate(_) -- line: 63
    -- upvalues: TemplateOne (copy), Template (copy)
    return TemplateOne, Template
end

local v8 = false
local v9 = false
local v10 = HDAdminMain:GetModule("Signal").new()
local v11 = TweenInfo.new(0.2, Enum.EasingStyle.Circular)
local t5 = {}
local v12 = false

local function sortCommands(p7) -- line: 78
    -- upvalues: HDAdminMain (copy), v12 (ref)
    local t6 = {}

    if not p7 or v12 then
        return
    end

    v12 = true

    local v13

    for v14, v15 in p7 do
        v15._pos = v14

        if v15.SortRandomToTop then
            if v13 == nil then
                v13 = v14
            end

            table.insert(t6, v15)
        end
    end

    if not v13 then
        return
    end

    local UserId = HDAdminMain.player.UserId
    local v17 = math.floor(os.time() / 43200) * UserId

    HDAdminMain:GetModule("cf"):SetSeed(v17)

    local v18 = tostring(t6[math.random(1, #t6)].Name):lower()

    table.sort(p7, function(p8, p9) -- line: 109
        -- upvalues: v18 (copy)
        local Override = p8.Override
        local Override2 = p9.Override
        local v19 = Override and Override:sub(2) or p8.Name
        local v20 = Override2 and Override2:sub(2) or p9.Name
        local v21 = tostring(v19):lower()
        local v22 = tostring(v20):lower()
        local v23 = p8.SortRandomToTop or p8.EmoteId
        local v24 = p9.SortRandomToTop or p9.EmoteId

        if v21 == v18 and v24 then
            return true
        end

        if v22 ~= v18 or not v23 then
            return (p8._pos or 9999) < (p9._pos or 9999)
        end

        return false
    end)
end

function t1.UpdateRunCommandIndicator(_, p11, p12) -- line: 129
    -- upvalues: t5 (copy)
    p12 = p12 or {}

    local v26, v27

    for v28, v29 in pairs(t5) do
        if v28.Name == p11 then
            v27 = v29
            break
        end

        local Groups = v28.Groups

        if Groups then
            for _, v30 in pairs(p12) do
                if table.find(Groups, v30) then
                    v28.ShowRevoke = nil
                    v26 = v29
                    break
                end
            end
        end

        v27 = v26
    end

    if v27 then
        v27(nil, true)
    end
end

local n1 = 0

function t1.SetupCommands(_, p14, p15, p16) -- line: 153
    -- upvalues: t1 (copy), HDAdminMain (copy), TemplateOne (copy), TemplateTwo (copy), t3 (copy), t4 (copy), v11 (copy), n1 (ref)
    local v31 = HDAdminMain.pdata.Rank or 0

    local function updateRotation(p17, p18, p19) -- line: 155
        -- upvalues: HDAdminMain (copy), v11 (copy)
        local v32 = if p18 then 0 else 90
        local Arrow = p17.Arrow

        if p19 then
            Arrow.Rotation = v32
        else
            HDAdminMain.tweenService:Create(Arrow, v11, {
                Rotation = v32
            }):Play()
        end
    end

    n1 += 1

    local v33 = n1
    local Y = TemplateOne.TextLabel.TextBounds.Y
    local v34 = p16

    for v35, v36 in p14 do
        if v35 % 20 == 0 then
            task.wait()
        end

        if n1 ~= v33 then
            return
        end

        local Name, Override = v36.Name, v36.Override

        if Override then
            Name = Override:sub(2)
        end

        local v37 = v36.Rank or 5

        v34 += 1

        local v38 = if p15.Name == "Buy" then "AE Command" .. v34 else HDAdminMain:GetModule("cf"):GenerateTagFromId(v34)
        local clone = TemplateOne:Clone()

        clone.BackgroundColor3 = HDAdminMain:GetModule("cf"):GetLabelBackgroundColor(v35)
        clone.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

        local v39 = false
        local Prefixes = v36.Prefixes

        if Prefixes and (Prefixes[1] == HDAdminMain.settings.UniversalPrefix or Prefixes[1] == HDAdminMain.settings.ChatPrefix) then
            v39 = true
            clone.TextLabel.Text = HDAdminMain.settings.ChatPrefix .. Name
        else
            clone.TextLabel.Text = HDAdminMain.pdata.Prefix .. Name
        end

        local TextLabel = clone.TextLabel
        local TextSize = HDAdminMain.textService:GetTextSize(TextLabel.Text, Y, Enum.Font.Roboto, TextLabel.AbsoluteSize)

        task.defer(function() -- line: 242
            -- upvalues: clone (copy), v36 (copy), HDAdminMain (copy)
            local EmoteId = v36.EmoteId

            if v36.IsBooster and EmoteId then
                local cf = HDAdminMain:GetModule("cf")

                if cf:GetEmotesDict()[tostring(EmoteId)] then
                    cf:SetupUnlockUGC(EmoteId, clone.UnlockUGC)
                    cf:SetupFavoriteUGC(EmoteId, clone.FavoriteUGC)
                end
            end
        end)

        if v36.SpecialColor then
            local OriginalName = v36.OriginalName
            local v40 = ("<font color=\"#%*\">%*</font>"):format(v36.SpecialColor:ToHex(), v36.SpecialColorName)

            TextLabel.RichText = true
            TextLabel.Text = OriginalName .. v40
        end

        local t7 = {}
        local clone2 = TextLabel:Clone()

        clone2.Position = TextLabel.Position + UDim2.new(0, TextSize.X + 5, 0, 0)
        clone2.TextColor3 = Color3.fromRGB(175, 175, 175)
        clone2.Name = "DetailsLabel"

        for _, v41 in pairs(v36.Args) do
            if (not v36.IsBooster or v41 ~= "player") and v41 ~= "details" then
                table.insert(t7, "<" .. (if v41 == "playerarg" then "player" elseif v41 == "userid" then "userId/username" else v41) .. ">")
            end
        end

        if v36.IsBooster then
            clone2.Text = ""
        else
            clone2.Text = table.concat(t7, "  ")
        end

        clone2.Parent = clone
        clone.Name = v38
        clone.Arrow.Rotation = 90
        clone.Visible = true

        local t8 = {}

        local function pressButton() -- line: 301
            -- upvalues: p15 (copy), v38 (copy), clone (copy), v39 (ref), t8 (ref), v36 (copy), HDAdminMain (copy), TemplateTwo (copy), t3 (copy), t4 (copy), v11 (copy)
            if #t8 > 0 then
                p15.CanvasSize = p15.CanvasSize - UDim2.new(0, 0, 0, #t8 * TemplateTwo.AbsoluteSize.Y)

                for _, v43 in pairs(t8) do
                    v43:Destroy()
                end

                t8 = {}
            end

            if clone.Arrow.Rotation == 90 then
                local Arrow = clone.Arrow

                HDAdminMain.tweenService:Create(Arrow, v11, {
                    Rotation = 0
                }):Play()

                local UndoAliases = v36.UndoAliases
                local n2 = 0

                for v44, v45 in pairs(t3) do
                    local v46 = v36[t4[v44]]

                    if v46 then
                        local v47 = type(v46) == "table"
                        local v48, v49

                        if v47 then
                            v49 = #v46 > 0
                        else
                            v48 = type(v46) == "string"
                        end

                        if v47 and v49 or not v47 and not v48 then
                            n2 += 1

                            local clone = TemplateTwo:Clone()

                            clone.Name = v38 .. " Info" .. HDAdminMain.alphabet[n2]
                            clone.Title.Text = v45 .. ":"

                            if n2 % 2 == 0 then
                                clone.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
                            else
                                clone.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                            end

                            local TextLabel = clone.TextLabel

                            clone.Parent = p15

                            local Prefix = HDAdminMain.pdata.Prefix
                            local v50 = v39

                            if v50 then
                                Prefix = HDAdminMain.settings.ChatPrefix
                            end

                            if v45 == "Loop" then
                                if v46 == true then
                                    TextLabel.Text = "Yes"
                                else
                                    TextLabel.Text = "No"
                                end
                            elseif v45 == "Undo" then
                                if UndoAliases then
                                    if v45 == "Alias" or v45 == "Undos" or v45 == "Undo" then
                                        local t9 = {}

                                        if v45 == "Undo" then
                                            v46 = UndoAliases
                                        end

                                        for _, v51 in pairs(v46) do
                                            table.insert(t9, Prefix .. v51)
                                        end

                                        if v45 == "Undo" then
                                            local UnFunction = v36.UnFunction

                                            if UnFunction then
                                                table.insert(t9, Prefix .. UnFunction)
                                            end
                                        end

                                        TextLabel.Text = table.concat(t9, " | ")
                                    elseif type(v46) == "table" then
                                        TextLabel.Text = table.concat(v46, ", ")
                                    elseif v45 == "Rank" then
                                        if v36.RankName == "Booster" then
                                            TextLabel.Text = v36.Rank
                                        else
                                            TextLabel.Text = v36.Rank .. " (" .. v36.RankName .. ")"
                                        end
                                    else
                                        TextLabel.Text = v46

                                        if v45 == "Desc" then
                                            local AbsoluteSize = clone.Title.AbsoluteSize
                                            local AbsoluteSize2 = clone.AbsoluteSize
                                            local _ = (clone.Title.AbsolutePosition.Y - clone.AbsolutePosition.Y) / 2
                                            local AbsoluteSize3 = TextLabel.AbsoluteSize
                                            local Y = AbsoluteSize3.Y
                                            local _ = TextLabel.Font
                                            local v54 = Vector2.new(AbsoluteSize3.X, AbsoluteSize3.Y * 100)
                                            local TextSize = HDAdminMain.textService:GetTextSize(v46, Y, Enum.Font.Roboto, v54)

                                            clone.UIAspectRatioConstraint:Destroy()
                                            TextLabel.Size = UDim2.new(0, TextSize.X, 0, TextSize.Y)
                                            clone.Title.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y)
                                            clone.Size = UDim2.new(0, AbsoluteSize2.X, 0, AbsoluteSize2.Y + (TextSize.Y - math.ceil(AbsoluteSize3.Y)))
                                            clone.Title.Position = UDim2.new(clone.Title.Position.X.Scale, 0, 0.5, 0)
                                            clone.TextLabel.Position = UDim2.new(clone.TextLabel.Position.X.Scale, 0, 0.5, 0)
                                        end
                                    end
                                else
                                    TextLabel.Text = Prefix .. v36.UnFunction
                                end
                            elseif v45 == "Alias" or v45 == "Undos" or UndoAliases and v45 == "Undo" then
                                local t10 = {}

                                if v45 == "Undo" then
                                    v46 = UndoAliases
                                end

                                for _, v55 in pairs(v46) do
                                    table.insert(t10, Prefix .. v55)
                                end

                                if v45 == "Undo" then
                                    local UnFunction = v36.UnFunction

                                    if UnFunction then
                                        table.insert(t10, Prefix .. UnFunction)
                                    end
                                end

                                TextLabel.Text = table.concat(t10, " | ")
                            elseif type(v46) == "table" then
                                TextLabel.Text = table.concat(v46, ", ")
                            elseif v45 == "Rank" then
                                if v36.RankName == "Booster" then
                                    TextLabel.Text = v36.Rank
                                else
                                    TextLabel.Text = v36.Rank .. " (" .. v36.RankName .. ")"
                                end
                            else
                                TextLabel.Text = v46

                                if v45 == "Desc" then
                                    local AbsoluteSize = clone.Title.AbsoluteSize
                                    local AbsoluteSize2 = clone.AbsoluteSize
                                    local _ = (clone.Title.AbsolutePosition.Y - clone.AbsolutePosition.Y) / 2
                                    local AbsoluteSize3 = TextLabel.AbsoluteSize
                                    local Y = AbsoluteSize3.Y
                                    local _ = TextLabel.Font
                                    local v58 = Vector2.new(AbsoluteSize3.X, AbsoluteSize3.Y * 100)
                                    local TextSize = HDAdminMain.textService:GetTextSize(v46, Y, Enum.Font.Roboto, v58)

                                    clone.UIAspectRatioConstraint:Destroy()
                                    TextLabel.Size = UDim2.new(0, TextSize.X, 0, TextSize.Y)
                                    clone.Title.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y)
                                    clone.Size = UDim2.new(0, AbsoluteSize2.X, 0, AbsoluteSize2.Y + (TextSize.Y - math.ceil(AbsoluteSize3.Y)))
                                    clone.Title.Position = UDim2.new(clone.Title.Position.X.Scale, 0, 0.5, 0)
                                    clone.TextLabel.Position = UDim2.new(clone.TextLabel.Position.X.Scale, 0, 0.5, 0)
                                end
                            end

                            clone.Visible = true
                            table.insert(t8, clone)
                        elseif not v47 then
                            v49 = #v46 > 0

                            if v49 then
                                n2 += 1

                                local clone = TemplateTwo:Clone()

                                clone.Name = v38 .. " Info" .. HDAdminMain.alphabet[n2]
                                clone.Title.Text = v45 .. ":"

                                if n2 % 2 == 0 then
                                    clone.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
                                else
                                    clone.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                                end

                                local TextLabel = clone.TextLabel

                                clone.Parent = p15

                                local Prefix = HDAdminMain.pdata.Prefix
                                local v59 = v39

                                if v59 then
                                    Prefix = HDAdminMain.settings.ChatPrefix
                                end

                                if v45 == "Loop" then
                                    if v46 == true then
                                        TextLabel.Text = "Yes"
                                    else
                                        TextLabel.Text = "No"
                                    end
                                elseif v45 == "Undo" then
                                    if UndoAliases then
                                        if v45 == "Alias" or v45 == "Undos" or v45 == "Undo" then
                                            local t12 = {}

                                            if v45 == "Undo" then
                                                v46 = UndoAliases
                                            end

                                            for _, v60 in pairs(v46) do
                                                table.insert(t12, Prefix .. v60)
                                            end

                                            if v45 == "Undo" then
                                                local UnFunction = v36.UnFunction

                                                if UnFunction then
                                                    table.insert(t12, Prefix .. UnFunction)
                                                end
                                            end

                                            TextLabel.Text = table.concat(t12, " | ")
                                        elseif type(v46) == "table" then
                                            TextLabel.Text = table.concat(v46, ", ")
                                        elseif v45 == "Rank" then
                                            if v36.RankName == "Booster" then
                                                TextLabel.Text = v36.Rank
                                            else
                                                TextLabel.Text = v36.Rank .. " (" .. v36.RankName .. ")"
                                            end
                                        else
                                            TextLabel.Text = v46

                                            if v45 == "Desc" then
                                                local AbsoluteSize = clone.Title.AbsoluteSize
                                                local AbsoluteSize2 = clone.AbsoluteSize
                                                local _ = (clone.Title.AbsolutePosition.Y - clone.AbsolutePosition.Y) / 2
                                                local AbsoluteSize3 = TextLabel.AbsoluteSize
                                                local Y = AbsoluteSize3.Y
                                                local _ = TextLabel.Font
                                                local v63 = Vector2.new(AbsoluteSize3.X, AbsoluteSize3.Y * 100)
                                                local TextSize = HDAdminMain.textService:GetTextSize(v46, Y, Enum.Font.Roboto, v63)

                                                clone.UIAspectRatioConstraint:Destroy()
                                                TextLabel.Size = UDim2.new(0, TextSize.X, 0, TextSize.Y)
                                                clone.Title.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y)
                                                clone.Size = UDim2.new(0, AbsoluteSize2.X, 0, AbsoluteSize2.Y + (TextSize.Y - math.ceil(AbsoluteSize3.Y)))
                                                clone.Title.Position = UDim2.new(clone.Title.Position.X.Scale, 0, 0.5, 0)
                                                clone.TextLabel.Position = UDim2.new(clone.TextLabel.Position.X.Scale, 0, 0.5, 0)
                                            end
                                        end
                                    else
                                        TextLabel.Text = Prefix .. v36.UnFunction
                                    end
                                elseif v45 == "Alias" or v45 == "Undos" or UndoAliases and v45 == "Undo" then
                                    local t13 = {}

                                    if v45 == "Undo" then
                                        v46 = UndoAliases
                                    end

                                    for _, v64 in pairs(v46) do
                                        table.insert(t13, Prefix .. v64)
                                    end

                                    if v45 == "Undo" then
                                        local UnFunction = v36.UnFunction

                                        if UnFunction then
                                            table.insert(t13, Prefix .. UnFunction)
                                        end
                                    end

                                    TextLabel.Text = table.concat(t13, " | ")
                                elseif type(v46) == "table" then
                                    TextLabel.Text = table.concat(v46, ", ")
                                elseif v45 == "Rank" then
                                    if v36.RankName == "Booster" then
                                        TextLabel.Text = v36.Rank
                                    else
                                        TextLabel.Text = v36.Rank .. " (" .. v36.RankName .. ")"
                                    end
                                else
                                    TextLabel.Text = v46

                                    if v45 == "Desc" then
                                        local AbsoluteSize = clone.Title.AbsoluteSize
                                        local AbsoluteSize2 = clone.AbsoluteSize
                                        local _ = (clone.Title.AbsolutePosition.Y - clone.AbsolutePosition.Y) / 2
                                        local AbsoluteSize3 = TextLabel.AbsoluteSize
                                        local Y = AbsoluteSize3.Y
                                        local _ = TextLabel.Font
                                        local v67 = Vector2.new(AbsoluteSize3.X, AbsoluteSize3.Y * 100)
                                        local TextSize = HDAdminMain.textService:GetTextSize(v46, Y, Enum.Font.Roboto, v67)

                                        clone.UIAspectRatioConstraint:Destroy()
                                        TextLabel.Size = UDim2.new(0, TextSize.X, 0, TextSize.Y)
                                        clone.Title.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y)
                                        clone.Size = UDim2.new(0, AbsoluteSize2.X, 0, AbsoluteSize2.Y + (TextSize.Y - math.ceil(AbsoluteSize3.Y)))
                                        clone.Title.Position = UDim2.new(clone.Title.Position.X.Scale, 0, 0.5, 0)
                                        clone.TextLabel.Position = UDim2.new(clone.TextLabel.Position.X.Scale, 0, 0.5, 0)
                                    end
                                end

                                clone.Visible = true
                                table.insert(t8, clone)
                            end
                        end
                    end
                end

                local v68 = #t8 * TemplateTwo.AbsoluteSize.Y

                p15.CanvasSize = p15.CanvasSize + UDim2.new(0, 0, 0, v68)

                if clone.AbsolutePosition.Y > p15.AbsolutePosition.Y + p15.AbsoluteSize.Y - v68 / 1.5 then
                    p15.CanvasPosition = p15.CanvasPosition + Vector2.new(0, v68)
                end
            else
                local Arrow = clone.Arrow

                HDAdminMain.tweenService:Create(Arrow, v11, {
                    Rotation = 90
                }):Play()
            end
        end

        local Expand = clone.Expand

        if v36.IsBooster then
            Expand.Visible = false
            clone.Arrow.Visible = false
        end

        if HDAdminMain.device == "Mobile" then
        end

        Expand.MouseButton1Click:Connect(function() -- line: 403
            -- upvalues: pressButton (copy)
            pressButton()
        end)

        local RunCommand, RunIcon, PendingIcon, _ = clone.RunCommand, clone.RunIcon, clone.PendingIcon, clone.RevokeIcon

        HDAdminMain:GetModule("PageCommands"):SetupUICommandRunner(clone, v36)

        local v69 = if (v37 <= v31 or v36.IsBooster) and not v36.DisabledByOwner then 0 else 0.5

        RunIcon.ImageTransparency = v69
        PendingIcon.ImageTransparency = v69
        TextLabel.TextTransparency = v69
        clone2.TextTransparency = v69

        local v70 = TextLabel.Position + UDim2.new(0, TextSize.X, 0, 0)
        local v71 = UDim2.new(v70.X.Scale, v70.X.Offset + 3, 0.9, 0)

        RunCommand.Size = v71
        RunCommand.Position = UDim2.new(0, 0, 0.5, 0)
        RunCommand.AnchorPoint = Vector2.new(0, 0.5)
        Expand.Size = UDim2.new(1 - v71.X.Scale, -v71.X.Offset, 0.9, 0)
        Expand.AnchorPoint = Vector2.new(1, 0.5)
        Expand.Position = UDim2.new(1, 0, 0.5, 0)
        t1:UpdateRunCommandIndicator(v36.Name)
        clone.Parent = p15
    end

    return v34
end

function t1.SetupUICommandRunner(_, p21, p22, p23) -- line: 448
    -- upvalues: HDAdminMain (copy), v9 (ref), v10 (copy), t5 (copy)
    local RunCommand, RunIcon, PendingIcon, RevokeIcon = p21.RunCommand, p21.RunIcon, p21.PendingIcon, p21.RevokeIcon
    local v72 = p23 or ""

    RunIcon.Visible = true
    PendingIcon.Visible = true

    local Name = p22.Name
    local v73 = p22.Groups or {}
    local v74 = #v73
    local v75

    local function showRevoke() -- line: 460
        -- upvalues: p22 (copy), PendingIcon (copy), RevokeIcon (copy), v75 (ref), t5 (copy)
        PendingIcon.Visible = false
        RevokeIcon.Visible = true
        t5[p22] = v75
    end

    v75 = function(p24, p25, p26) -- line: 465
        -- upvalues: p22 (copy), RunCommand (copy), RunIcon (copy), PendingIcon (copy), RevokeIcon (copy), v72 (copy), Name (copy), v73 (copy), v75 (ref), HDAdminMain (copy), v9 (ref), v10 (copy), t5 (copy)
        if p24 or p26 then
            p22.ShowRevoke = nil
        end

        local Visible = RevokeIcon.Visible

        if p25 then
            Visible = true
        end

        if p24 ~= nil then
            Visible = p24
        end

        if p24 == nil and not Visible and v9 then
            return
        end

        local v76 = true

        if v9 or p25 then
            v76 = false
        else
            v9 = true
        end

        if Visible then
            t5[p22] = nil
        end

        RunIcon.Visible = false
        RunCommand.Visible = false
        RevokeIcon.Visible = false
        PendingIcon.Visible = true
        task.defer(function() -- line: 491
            -- upvalues: p25 (copy), RunIcon (copy), PendingIcon (copy), RevokeIcon (copy)
            if p25 then
                return
            end

            repeat
                PendingIcon.Rotation += 15
                task.wait(0.001)
            until RunIcon.Visible or RevokeIcon.Visible or not PendingIcon.Visible

            PendingIcon.Rotation = 0
        end)

        local v77 = if Visible then "un" else ""
        local v78 = p22.Prefixes[1]
        local Prefix = HDAdminMain.pdata.Prefix
        local v79 = (if v78 and (v78 == HDAdminMain.settings.ChatPrefix or v78 == HDAdminMain.settings.UniversalPrefix) then v78 else Prefix) .. v77 .. Name .. v72
        local TextChannels = HDAdminMain.textChatService:FindFirstChild("TextChannels")

        if TextChannels then
            local _ = TextChannels.RBXGeneral
        end

        if p24 == nil then
            for _, v80 in pairs(v73) do
                v10:Fire(v80)
            end
        end

        local v81 = if p24 == true or p25 then true else HDAdminMain.signals.RequestCommand:InvokeServer(v79)

        if p24 ~= true and not p25 then
            task.wait(0.5)
        end

        if not (v81 or p25) then
            Visible = not Visible
        end

        if not p22.CanUndo or Visible then
            RunIcon.Visible = true
            t5[p22] = nil
        else
            p22.ShowRevoke = v72
            PendingIcon.Visible = false
            RevokeIcon.Visible = true
            t5[p22] = v75
        end

        RunCommand.Visible = true

        if v76 then
            v9 = false
        end
    end

    RunCommand.MouseButton1Click:Connect(function() -- line: 547
        -- upvalues: p22 (copy), RevokeIcon (copy), v72 (copy), v75 (ref)
        if p22.ShowRevoke ~= v72 or RevokeIcon.Visible ~= true then
            v75()
        else
            v75(nil, nil, true)
        end
    end)
    task.defer(function() -- line: 554
        -- upvalues: p22 (copy), PendingIcon (copy), RevokeIcon (copy), v72 (copy), v75 (ref), t5 (copy)
        for _ = 1, 20 do
            if p22.ShowRevoke == v72 then
                PendingIcon.Visible = false
                RevokeIcon.Visible = true
                t5[p22] = v75

                return
            end

            task.wait(0.1)
        end
    end)

    if v74 > 0 then
        v10:Connect(function(p27) -- line: 564
            -- upvalues: RevokeIcon (copy), v73 (copy), v75 (ref)
            for _, v82 in pairs(v73) do
                if p27 == v82 and RevokeIcon.Visible then
                    v75(true)

                    return
                end
            end
        end)
    end
end

local Text
local n3 = 0

function t1.CreateCommands(_) -- line: 578
    -- upvalues: t1 (copy), HDAdminMain (copy), Commands (copy), t2 (copy), TemplateOne (copy), TemplateGamepass (copy), v8 (ref), sortCommands (copy), Text (ref), n3 (ref)
    if v8 then
        return
    end

    v8 = true
    sortCommands(HDAdminMain.commandInfo)
    n3 = t2.commands.CanvasPosition.Y
    HDAdminMain:GetModule("cf"):ClearPage(t2.commands)

    local Gamepasses = HDAdminMain:GetModule("cf"):GetGamepasses()
    local t15 = {}
    local t16 = {}
    local _ = Commands.SearchBar.Frame.TextBox
    local Text2 = Commands.SearchBar.Frame.TextBox.Text

    local function getRankName(p29) -- line: 595
        if p29.IsBooster then
            return "Booster"
        end

        return p29.RankName or "Unknown"
    end

    local v83 = false

    for _, v84 in pairs(HDAdminMain.settings.Ranks) do
        if v84[2] == "Booster" then
            v83 = true
        end
    end

    if not v83 then
        table.insert(HDAdminMain.settings.Ranks, {
            5.1,
            "Booster",
            {}
        })
    end

    for v85, v86 in pairs(HDAdminMain.settings.Ranks) do
        local v87 = v86[1]
        local v88 = v86[2]

        table.insert(t16, {
            v87,
            v88,
            {}
        })
        t15[v88] = v85
    end

    for _, v89 in pairs(HDAdminMain.commandInfo) do
        if not v89.IgnoreDisplay and (not v89.IsBooster or tostring(Text2):lower() == "booster") then
            local v100 = string.lower(v89.Name)
            local v101 = if v89.IsBooster then "Booster" else v89.RankName or "Unknown"
            local v102 = string.lower(v101) == string.lower(Text2)

            if #Text2 > 0 then
                local Aliases = v89.Aliases

                if typeof(Aliases) == "table" then
                    for _, v103 in Aliases do
                        if string.lower((string.sub(Text2, 1, #v103))) == v103 then
                            v102 = true
                            break
                        end
                    end
                end
            end

            if string.match(v100, Text2) or v102 then
                local v105 = t15[if v89.IsBooster then "Booster" else v89.RankName or "Unknown"]

                if not v105 then
                    local Rank = v89.Rank

                    for _, v106 in pairs(HDAdminMain.settings.Ranks) do
                        local v107 = v106[1]
                        local v108 = v106[2]

                        if Rank < v107 then
                            v105 = t15[v108]
                            break
                        end
                    end
                end

                if v105 then
                    table.insert(t16[v105][3], v89)
                end
            end
        end
    end

    local _ = HDAdminMain.pdata.Rank or 0
    local n4 = 0

    for _, v110 in pairs(t16) do
        local v111 = v110[1]
        local v112 = v110[2]
        local v113 = v110[3]
        local v114 = Gamepasses[tostring(v111)]
        local v115 = not not (if HDAdminMain.settings.ShowOnlyUsableAndBuyableCommands then not (HDAdminMain.pdata.Rank < v111) or v112 == "Booster" or v114 else not HDAdminMain.settings.OnlyShowUsableCommands or not (HDAdminMain.pdata.Rank < v111) or v112 == "Booster")

        if #v113 > 0 and v115 then
            local clone = TemplateOne:Clone()

            clone.BackgroundColor3 = Color3.fromRGB(95, 95, 95)
            clone.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

            if v111 == 5 then
                clone.TextLabel.Text = v112
            elseif v112 == "Booster" then
                clone.TextLabel.Text = "Type /commands to view"
            else
                clone.TextLabel.Text = v112 .. " +"
            end

            local v116 = n4 + 1

            clone.Name = HDAdminMain:GetModule("cf"):GenerateTagFromId(v116)
            clone.TextLabel.Position = UDim2.new(0.04, 0, 0.5, 0)
            clone.Arrow:Destroy()
            clone.Visible = true
            clone.Parent = t2.commands

            if v114 then
                local v117 = v116

                for v118, v119 in pairs(v114) do
                    local v120 = tonumber(v118)
                    local clone = TemplateGamepass:Clone()

                    clone.Name = HDAdminMain:GetModule("cf"):GenerateTagFromId(v117)
                    clone.Parent = t2.commands
                    v117 += 1
                    v116 = v117
                    clone.ItemTitle.Text = v119.Name
                    clone.ItemImage.Image = "rbxassetid://" .. v119.IconImageAssetId
                    clone.ItemDesc.Text = ("Unlock %* commands"):format(v112)
                    clone.Unlock.Visible = true
                    clone.Visible = true

                    local Unlock, Unlocked = clone.Unlock, clone.Unlocked
                    local v121 = false

                    local function updateUnlock(p30) -- line: 714
                        -- upvalues: v120 (copy), Unlock (copy), Unlocked (copy), v121 (ref), HDAdminMain (copy)
                        Unlock.Visible = false
                        Unlocked.Visible = true

                        local v122 = if p30 == nil then HDAdminMain.marketplaceService:UserOwnsGamePassAsync(HDAdminMain.player.UserId, v120) else p30

                        Unlock.Visible = not v122
                        Unlocked.Visible = v122

                        if not v122 and not v121 then
                            v121 = true
                            Unlock.MouseButton1Click:Connect(function() -- line: 725
                                -- upvalues: v120 (copy), HDAdminMain (copy)
                                HDAdminMain:GetModule("cf"):PromptGamepass(HDAdminMain.player, v120)
                            end)
                        end
                    end

                    task.spawn(updateUnlock)
                end
            end

            n4 = t1:SetupCommands(v113, t2.commands, v116)
        end
    end

    if Text == Text2 and n3 then
        local function updateCanvas() -- line: 748
            -- upvalues: t2 (copy), n3 (ref)
            t2.commands.CanvasPosition = Vector2.new(0, n3)
        end

        t2.commands.CanvasPosition = Vector2.new(0, n3)
        task.defer(updateCanvas)
    end

    Text = Text2
    coroutine.wrap(function() -- line: 757
        -- upvalues: v8 (ref)
        wait(0.5)
        v8 = false
    end)()
end

function t1.CreateVoiceChat(_) -- line: 767
end

function t1.CreateMorphs(_) -- line: 807
    -- upvalues: HDAdminMain (copy), Commands (copy), t2 (copy), Template (copy)
    HDAdminMain:GetModule("cf"):ClearPage(t2.morphs)

    local t19 = {}
    local Text = Commands.SearchBar.Frame.TextBox.Text

    for v123, _ in pairs(HDAdminMain.morphNames) do
        local v124 = string.lower(v123)

        if string.match(v124, Text) then
            table.insert(t19, v123)
        end
    end

    table.sort(t19)
    table.insert(t19, 1, HDAdminMain.pdata.Prefix .. "morph <player> <morphName>")

    for v126, v127 in pairs(t19) do
        local clone = Template:Clone()

        if v126 == 1 then
            clone.BackgroundColor3 = Color3.fromRGB(95, 95, 95)
        else
            clone.BackgroundColor3 = HDAdminMain:GetModule("cf"):GetLabelBackgroundColor(v126)
        end

        clone.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        clone.TextLabel.Text = v127
        clone.Name = v127
        clone.Visible = true
        clone.Parent = t2.morphs
    end

    t2.morphs.CanvasSize = UDim2.new(0, 0, 0, #t19 * Template.AbsoluteSize.Y)
end

local t20 = {
    { { 0, "Colors" } },
    {
        { 0, "Qualifiers (select certain players)" },
        { "Me" },
        { "All" },
        { "Random" },
        { "Admins/NonAdmins" },
        { "Friends/NonFriends" },
        { "NBC/BC/TBC/OBC/Premium(prem)" },
        { "R6/R15" },
        { "Rthro/NonRthro" },
        { "@(RankName)" },
        { "%(TeamName)" }
    },
    {
        { 0, "Shortcuts" },
        { "' (Quote) to toggle cmdbar (computer)" },
        { "; (Semicolon) to toggle cmdbar2 (computer)" }
    },
    {
        { 0, "Tips" },
        { "/e for silent commands   (/e ;jump me)" },
        { "Batch commands   (;jump me ;kill me)" },
        { "Select multiple players   (;jump me,bc,r15)" },
        { "Shorten names   (;jump ForeverHD = ;jump for)" },
        { "Cases do not matter   (;jUmP mE = ;jump me)" }
    }
}
local v128

for v129, v130 in pairs(t20) do
    if v130[1][1] == 0 and v130[1][2] == "Colors" then
        v128 = v129
    end
end

for _, v131 in pairs(HDAdminMain.settings.Colors) do
    local v132 = v131[1]
    local v133 = v131[2]
    local t21 = {
        v133 .. " (" .. v132 .. ")"
    }

    table.insert(t20[v128], t21)
    table.insert(HDAdminMain.colors, v133)
end

function t1.CreateDetails(_) -- line: 897
    -- upvalues: HDAdminMain (copy), t2 (copy), Template (copy), t20 (copy)
    HDAdminMain:GetModule("cf"):ClearPage(t2.details)

    local n5 = 0

    for _, v135 in pairs(t20) do
        for v137, v138 in pairs(v135) do
            local clone = Template:Clone()

            if v137 == 1 then
                clone.BackgroundTransparency = 0.93
                clone.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                clone.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                clone.TextLabel.Text = v138[2]
            else
                clone.BackgroundTransparency = 1

                if v137 % 2 == 0 then
                    clone.BackgroundTransparency -= 0.01
                end

                clone.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                clone.TextLabel.Text = v138[1]
            end

            clone.Visible = true
            clone.Parent = t2.details
            n5 += 1
        end
    end

    t2.details.CanvasSize = UDim2.new(0, 0, 0, n5 * Template.AbsoluteSize.Y)
end

return t1
