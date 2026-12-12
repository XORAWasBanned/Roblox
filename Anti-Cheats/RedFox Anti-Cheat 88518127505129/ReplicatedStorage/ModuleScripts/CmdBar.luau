-- Path: ReplicatedStorage.HDAdminHDClient.Modules.CmdBar
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain
local t1 = {}

t1.cmdbarToggled = HDAdminMain:GetModule("Signal").new()
t1.isOpen = false

local CustomTopBar = HDAdminMain.gui.CustomTopBar
local t2 = {
    "Chat",
    "PlayerList"
}
local t3 = {}
local CmdBar = HDAdminMain.gui.CmdBar
local v1 = false
local t4 = {}
local n1 = 1
local v2 = true
local t5 = {
    maxSuggestions = 5,
    suggestionPos = 1,
    suggestionDisplayed = 0,
    forceExecute = false,
    currentBarCommand = nil,
    mainParent = CmdBar,
    textBox = CmdBar.SearchFrame.TextBox,
    rframe = CmdBar.ResultsFrame,
    highlightColor = Color3.fromRGB(50, 50, 50),
    otherColor = Color3.fromRGB(80, 80, 80),
    suggestionLabels = {}
}

local function selectSuggestion(p1) -- line: 39
    -- upvalues: HDAdminMain (copy)
    local v3 = p1.suggestionLabels["Label" .. p1.suggestionPos]

    if p1.specificArg then
        local v4 = v3.Name .. " "

        p1.textBox.Text = v4
        coroutine.wrap(function() -- line: 46
            -- upvalues: p1 (copy)
            for _ = 1, 10 do
                p1.textBox:ReleaseFocus()
                wait()
            end
        end)()
        wait()
        p1.textBox.Text = v4
    else
        local t6 = {}
        local n2 = -1
        local v5 = string.sub(p1.textBox.Text, 1, 1)

        p1.textBox.Text:gsub("([^" .. HDAdminMain.pdata.SplitKey .. "]+)", function(p2) -- line: 58
            -- upvalues: v3 (copy), t6 (copy), n2 (ref)
            n2 += 1

            if not (n2 > v3.ArgPos - 1) then
                table.insert(t6, p2 .. " ")
            end
        end)

        local v8 = (((if n2 == 0 and (v5 == HDAdminMain.settings.UniversalPrefix or v5 == HDAdminMain.settings.ChatPrefix or v5 == HDAdminMain.pdata.Prefix) then v5 else "") .. table.concat(t6, "")) .. v3.Name) .. HDAdminMain.pdata.SplitKey

        p1.textBox.Text = v8
        wait()
        p1.textBox.Text = v8
        p1.textBox.CursorPosition = #v8 + 1
    end
end

CmdBar.Visible = false

local function createSuggestionLabels(p3) -- line: 83
    -- upvalues: selectSuggestion (copy)
    for i = 1, p3.maxSuggestions do
        local clone = p3.rframe.LabelTemplate:Clone()

        clone.Name = "Label" .. i
        clone.Visible = false
        clone.Parent = p3.rframe
        clone.MouseEnter:Connect(function() -- line: 89
            -- upvalues: p3 (copy), i (copy)
            p3.suggestionPos = i
        end)
        clone.MouseButton1Up:Connect(function() -- line: 92
            -- upvalues: p3 (copy), i (copy), selectSuggestion (copy)
            p3.suggestionPos = i
            selectSuggestion(p3)
        end)
    end
end

local function setupEnterPress(p4) -- line: 100
    -- upvalues: t1 (copy), HDAdminMain (copy), selectSuggestion (copy)
    p4.textBox.FocusLost:connect(function(p5) -- line: 101
        -- upvalues: p4 (copy), t1 (copy), HDAdminMain (copy), selectSuggestion (copy)
        if p4.mainParent.Name ~= "CmdBar" or p4.specificArg then
            if p4.suggestionDisplayed > 0 then
                selectSuggestion(p4, p4.specificArg)
            end
        elseif p4.suggestionDisplayed > 0 and not forceExecute and HDAdminMain.device ~= "Mobile" then
            selectSuggestion(p4)
        elseif p5 then
            if forceExecute then
                selectSuggestion(p4)
            end

            t1:CloseCmdBar()

            if #p4.textBox.Text > 1 then
                local Text = p4.textBox.Text
                local v9 = string.sub(Text, 1, 1)

                if v9 ~= HDAdminMain.settings.UniversalPrefix and v9 ~= HDAdminMain.settings.ChatPrefix and v9 ~= HDAdminMain.pdata.Prefix then
                    Text = HDAdminMain.pdata.Prefix .. Text
                end

                if string.sub(Text, -1) == " " then
                    Text = string.sub(Text, 1, -1)
                end

                HDAdminMain.signals.RequestCommandSilent:InvokeServer(Text)
            end
        end
    end)
end

function t1.SetupTextbox(_, p7, p8) -- line: 133
    -- upvalues: t1 (copy), HDAdminMain (copy), t4 (copy), selectSuggestion (copy), createSuggestionLabels (copy)
    local function collectArguments(p9, p10, p11, p12) -- line: 134
        -- upvalues: p8 (copy)
        local v12 = string.sub(string.lower(p12), 1, #p10) == p10
        local v13

        if v12 then
            table.insert(p9, {
                Name = p12,
                ArgPos = p11
            })
            v13 = #p9 == p8.maxSuggestions
        end

        if v12 and v13 then
            return true
        end
    end

    local specificArg = p8.specificArg

    t4[p7] = p8
    createSuggestionLabels(p8)
    p8.textBox.FocusLost:connect(function(p13) -- line: 101
        -- upvalues: p8 (copy), t1 (copy), HDAdminMain (copy), selectSuggestion (copy)
        if p8.mainParent.Name ~= "CmdBar" or p8.specificArg then
            if p8.suggestionDisplayed > 0 then
                selectSuggestion(p8, p8.specificArg)
            end
        elseif p8.suggestionDisplayed > 0 and not forceExecute and HDAdminMain.device ~= "Mobile" then
            selectSuggestion(p8)
        elseif p13 then
            if forceExecute then
                selectSuggestion(p8)
            end

            t1:CloseCmdBar()

            if #p8.textBox.Text > 1 then
                local Text = p8.textBox.Text
                local v14 = string.sub(Text, 1, 1)

                if v14 ~= HDAdminMain.settings.UniversalPrefix and v14 ~= HDAdminMain.settings.ChatPrefix and v14 ~= HDAdminMain.pdata.Prefix then
                    Text = HDAdminMain.pdata.Prefix .. Text
                end

                if string.sub(Text, -1) == " " then
                    Text = string.sub(Text, 1, -1)
                end

                HDAdminMain.signals.RequestCommandSilent:InvokeServer(Text)
            end
        end
    end)

    local v15

    p8.textBox.Changed:connect(function(p14) -- line: 147
        -- upvalues: p8 (copy), collectArguments (copy), specificArg (copy), v15 (ref), HDAdminMain (copy)
        local v16 = string.sub(p8.textBox.Text, 1, 1)

        if not specificArg and v16 ~= HDAdminMain.settings.UniversalPrefix and v16 ~= HDAdminMain.settings.ChatPrefix and v16 ~= HDAdminMain.pdata.Prefix then
            p8.textBox.Text = HDAdminMain.pdata.Prefix

            if p8.textBox.CursorPosition < 2 then
                p8.textBox.CursorPosition = 2
            end
        else
            if p14 ~= "Text" then
                return
            end

            local n3 = -1
            local v17
            local t8 = {}

            if specificArg then
                n3 = 1
                table.insert(t8, p8.textBox.Text)
            else
                p8.textBox.Text:gsub("([^" .. HDAdminMain.pdata.SplitKey .. "]+)", function(p15) -- line: 164
                    -- upvalues: n3 (ref), v17 (ref), t8 (copy)
                    n3 += 1

                    if n3 == 0 then
                        v17 = p15
                    elseif n3 > 0 then
                        table.insert(t8, p15)
                    end
                end)

                if not (n3 > 0) or p8.currentBarCommand then
                    if n3 <= 0 then
                        p8.currentBarCommand = nil
                    end
                else
                    local v20 = string.sub(v17, 1, 1)

                    if v20 == HDAdminMain.settings.UniversalPrefix or v20 == HDAdminMain.settings.ChatPrefix or v20 == HDAdminMain.pdata.Prefix then
                        v17 = string.sub(v17, 2)
                    end

                    v17 = string.lower(v17)

                    for _, v22 in pairs(HDAdminMain.commandInfo) do
                        if string.lower(v22.Name) == v17 then
                            p8.currentBarCommand = v22
                        elseif v22.Aliases then
                            for _, v23 in pairs(v22.Aliases) do
                                if string.lower(v23) == v17 then
                                    p8.currentBarCommand = v22
                                end
                            end
                        end
                    end
                end
            end

            local t9 = {}

            p8.suggestionPos = 1

            if #p8.textBox.Text > 1 or specificArg and #p8.textBox.Text > 0 then
                if n3 == 0 then
                    local v24 = string.lower((string.sub(p8.textBox.Text, 2)))

                    string.lower((string.sub(p8.textBox.Text, 1, 1)))

                    for _, v25 in pairs(HDAdminMain.commandInfo) do
                        if not v25.IsBooster then
                            local v26 = string.lower(v25.Name)
                            local _ = v25.Prefixes[1]
                            local v28 = string.sub(v26, 1, #v24) == v24

                            if v28 or v26:match(v24) then
                                table.insert(t9, {
                                    ArgPos = 0,
                                    ExactMatchStart = v28,
                                    Name = v25.Name,
                                    Args = v25.Args,
                                    Prefixes = v25.Prefixes
                                })
                            end

                            local UnFunction = v25.UnFunction

                            if UnFunction then
                                local v31 = string.sub(string.lower(UnFunction), 1, #v24) == v24

                                if v31 or UnFunction:match(v24) then
                                    table.insert(t9, {
                                        ArgPos = 0,
                                        ExactMatchStart = v31,
                                        Name = UnFunction,
                                        Args = {},
                                        Prefixes = v25.Prefixes
                                    })
                                end
                            end

                            local function registerAliases(p16) -- line: 213
                                -- upvalues: t9 (copy), v24 (copy), v25 (copy)
                                local v32 = v25[p16]

                                if v32 then
                                    for _, v33 in pairs(v32) do
                                        local v36 = string.sub(string.lower(v33), 1, #v24) == v24

                                        if v36 or v33:match(v24) then
                                            table.insert(t9, {
                                                ArgPos = 0,
                                                ExactMatchStart = v36,
                                                Name = v33,
                                                Args = {},
                                                Prefixes = v25.Prefixes
                                            })
                                        end
                                    end
                                end
                            end

                            registerAliases("Aliases")
                            registerAliases("UndoAliases")
                        end
                    end
                elseif p8.currentBarCommand or specificArg then
                    local v37

                    if specificArg then
                        v37 = specificArg
                    else
                        local Args = p8.currentBarCommand.Args
                        local v38 = n3

                        v37 = Args[v38]
                    end

                    local v39 = string.lower(t8[n3])
                    local v40 = string.sub(p8.textBox.Text, -1)

                    if v40 ~= " " and v40 ~= HDAdminMain.pdata.SplitKey then
                        if v37 == "player" or v37 == "playerarg" then
                            for _, v41 in pairs(HDAdminMain.qualifiers) do
                                if collectArguments(t9, v39, n3, v41) then
                                    break
                                end
                            end

                            for _, child in pairs(HDAdminMain.players:GetChildren()) do
                                if collectArguments(t9, v39, n3, child.Name) then
                                    break
                                end
                            end
                        elseif v37 ~= "colour" and v37 ~= "color" and v37 ~= "color3" then
                            if v37 == "material" then
                                for _, v42 in pairs(HDAdminMain.materials) do
                                    if collectArguments(t9, v39, n3, v42) then
                                        break
                                    end
                                end
                            elseif v37 == "rank" then
                                for _, v43 in pairs(HDAdminMain.settings.Ranks) do
                                    if collectArguments(t9, v39, n3, v43[2]) then
                                        break
                                    end
                                end
                            elseif v37 == "team" or v37 == "teamcolor" then
                                for _, child in pairs(HDAdminMain.teams:GetChildren()) do
                                    if collectArguments(t9, v39, n3, child.Name) then
                                        break
                                    end
                                end
                            elseif v37 == "morph" then
                                for v44, _ in pairs(HDAdminMain.morphNames) do
                                    if collectArguments(t9, v39, n3, v44) then
                                        break
                                    end
                                end
                            elseif v37 == "tools" or v37 == "gears" or v37 == "tool" or v37 == "gear" then
                                for v45, _ in pairs(HDAdminMain.toolNames) do
                                    if collectArguments(t9, v39, n3, v45) then
                                        break
                                    end
                                end
                            end
                        else
                            for _, v46 in pairs(HDAdminMain.colors) do
                                if collectArguments(t9, v39, n3, v46) then
                                    break
                                end
                            end
                        end
                    end
                end
            end

            table.sort(t9, function(p17, p18) -- line: 293
                local ExactMatchStart = p17.ExactMatchStart
                local ExactMatchStart2 = p18.ExactMatchStart

                if ExactMatchStart and not ExactMatchStart2 then
                    return true
                end

                if ExactMatchStart2 and not ExactMatchStart then
                    return false
                end

                local Name = p17.Name
                local Name2 = p18.Name
                local v47 = Name and #Name or 0
                local v48 = Name2 and #Name2 or 0

                if not Name or not Name2 or v47 ~= v48 then
                    return v47 < v48
                end

                return Name:lower() < Name2:lower()
            end)
            p8.suggestionDisplayed = #t9

            if p8.currentBarCommand and #p8.currentBarCommand.Args == n3 and p8.suggestionDisplayed > 0 then
                forceExecute = true
            else
                forceExecute = false
            end

            for i = 1, p8.maxSuggestions do
                local v49 = t9[i]
                local v50 = p8.rframe:FindFirstChild("Label" .. i)

                if v50 then
                    if v49 then
                        local v51 = not not v49.Args
                        local v52 = not not (v51 and (v49.Prefixes[1] == HDAdminMain.settings.UniversalPrefix or v49.Prefixes[1] == HDAdminMain.settings.ChatPrefix))
                        local t13 = {}

                        if v51 then
                            for _, v53 in pairs(v49.Args) do
                                if not v52 or v53 ~= "player" or v53 == "playerarg" then
                                    table.insert(t13, "<" .. v53 .. ">")
                                end
                            end
                        end

                        v50.TextLabel.Text = v49.Name .. " " .. table.concat(t13, " ")

                        if i == p8.suggestionPos then
                            v50.BackgroundColor3 = p8.highlightColor
                        else
                            v50.BackgroundColor3 = p8.otherColor
                        end

                        p8.suggestionLabels["Label" .. i] = v49

                        if p8.mainParent.Name ~= "CmdBar" then
                            local Y = p8.rframe.LabelTemplate.AbsoluteSize.Y
                            local v56 = Y * i
                            local v57 = p8.rframe.AbsolutePosition.Y + v56

                            if HDAdminMain.gui.Notices.AbsoluteSize.Y < v57 + 5 then
                                v15 = v15 or p8.mainParent.Position
                                p8.mainParent.Position = p8.mainParent.Position - UDim2.new(0, 0, 0, Y)
                            end
                        end

                        v50.Visible = true
                    else
                        v50.Visible = false
                    end
                end
            end

            if v15 and #t9 < 1 then
                p8.mainParent.Position = v15
                v15 = nil
            end

            if not (#t9 < 1) or p8.mainParent.Name == "CmdBar" then
                p8.mainParent.ClipsDescendants = false
            else
                p8.mainParent.ClipsDescendants = true
            end
        end
    end)
end

t1:SetupTextbox("cmdbar1", t5)

function t1.ToggleBar(_, p20) -- line: 386
    -- upvalues: HDAdminMain (copy), t4 (copy)
    if p20 == Enum.KeyCode.Quote then
        if HDAdminMain.gui.CmdBar.Visible then
            HDAdminMain:GetModule("CmdBar"):CloseCmdBar()
        else
            HDAdminMain:GetModule("CmdBar"):OpenCmdBar()
        end
    elseif p20 == Enum.KeyCode.Semicolon then
        local Cmdbar2 = HDAdminMain.settings.Cmdbar2

        if HDAdminMain.pdata.Rank > 0 or Cmdbar2 <= 0 then
            if HDAdminMain.pdata.Rank < Cmdbar2 then
                local v58 = HDAdminMain:GetModule("cf"):FormatNotice("CommandBarLocked", "2", HDAdminMain:GetModule("cf"):GetRankName(Cmdbar2))

                HDAdminMain:GetModule("Notices"):Notice("Error", v58[1], v58[2])
            else
                local cmdbar2 = t4.cmdbar2

                if not cmdbar2 then
                    HDAdminMain:GetModule("ClientCommands").cmdbar2.Function()
                elseif cmdbar2.mainParent.Visible then
                    cmdbar2.mainParent.Visible = false
                else
                    cmdbar2.mainParent.Visible = true
                end
            end
        end
    end
end

function t1.OpenCmdBar(_) -- line: 416
    -- upvalues: t1 (copy), HDAdminMain (copy), CustomTopBar (copy), t2 (copy), t3 (copy), CmdBar (copy), v1 (ref), n1 (ref), v2 (ref), t5 (copy)
    local Cmdbar = HDAdminMain.settings.Cmdbar

    if (HDAdminMain.pdata.Rank > 0 or Cmdbar <= 0) and not v1 then
        v1 = true

        if not (HDAdminMain.pdata.Rank < Cmdbar) then
            local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid()
            local v59 = Humanoid and Humanoid.MoveDirection.Magnitude > 0

            task.defer(function() -- line: 427
                -- upvalues: v59 (copy), t5 (copy)
                t5.textBox.TextEditable = true

                for _ = 1, 5 do
                    if v59 then
                        t5.textBox:ReleaseFocus()
                    else
                        t5.textBox:CaptureFocus()
                    end

                    task.wait(0.03)
                end
            end)
            t1.isOpen = true
            t1.cmdbarToggled:Fire(true)

            for _, v60 in pairs(t2) do
                t3[v60] = HDAdminMain.starterGui:GetCoreGuiEnabled(v60)
                HDAdminMain.starterGui:SetCoreGuiEnabled(Enum.CoreGuiType[v60], false)
            end

            CustomTopBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            n1 = CustomTopBar.BackgroundTransparency
            v2 = CustomTopBar.Visible
            CustomTopBar.BackgroundTransparency = 0
            CustomTopBar.Visible = true
            t5.textBox.Text = ""
            CmdBar.Visible = true
            wait()
            t5.textBox.Text = HDAdminMain.pdata.Prefix
            t5.textBox.CursorPosition = 3

            return true
        end

        local v61 = HDAdminMain:GetModule("cf"):FormatNotice("CommandBarLocked", "", HDAdminMain:GetModule("cf"):GetRankName(Cmdbar))

        HDAdminMain:GetModule("Notices"):Notice("Error", v61[1], v61[2])
    end

    return false
end

function t1.CloseCmdBar(_) -- line: 462
    -- upvalues: t1 (copy), HDAdminMain (copy), CustomTopBar (copy), t2 (copy), t3 (copy), CmdBar (copy), v1 (ref), n1 (ref), v2 (ref), t5 (copy)
    if not v1 then
        return
    end

    v1 = false
    task.defer(function() -- line: 466
        -- upvalues: t5 (copy)
        for _ = 1, 5 do
            t5.textBox:ReleaseFocus()
            task.wait(0.02)
        end

        t5.textBox.TextEditable = false
    end)
    CmdBar.Visible = false

    for _, v62 in pairs(t2) do
        local v63 = t3[v62]

        if v63 then
            HDAdminMain.starterGui:SetCoreGuiEnabled(Enum.CoreGuiType[v62], v63)
        end
    end

    t1.isOpen = false
    t1.cmdbarToggled:Fire(false)
    CustomTopBar.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
    CustomTopBar.BackgroundTransparency = n1
    CustomTopBar.Visible = v2
end

function t1.PressedArrowKey(_, p24) -- line: 488
    -- upvalues: t4 (copy), selectSuggestion (copy)
    for _, v64 in pairs(t4) do
        if v64.mainParent.Visible and v64.textBox:IsFocused() then
            local v65 = v64.rframe:FindFirstChild("Label" .. v64.suggestionPos)

            if p24 == Enum.KeyCode.Down then
                v64.suggestionPos += 1

                if v64.suggestionPos > v64.suggestionDisplayed then
                    v64.suggestionPos = 1
                end
            elseif p24 == Enum.KeyCode.Up then
                v64.suggestionPos -= 1

                if v64.suggestionPos < 1 then
                    v64.suggestionPos = v64.suggestionDisplayed
                end
            elseif p24 == Enum.KeyCode.Right then
                selectSuggestion(v64)
            end

            local v66 = v64.rframe["Label" .. v64.suggestionPos]

            if v66 ~= v65 then
                v65.BackgroundColor3 = v64.otherColor
                v66.BackgroundColor3 = v64.highlightColor
            end
        end
    end
end

return t1
