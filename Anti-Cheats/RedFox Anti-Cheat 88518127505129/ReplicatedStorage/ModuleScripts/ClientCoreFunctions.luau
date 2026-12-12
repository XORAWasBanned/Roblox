-- Path: ReplicatedStorage.HDAdminHDClient.Modules.ClientCoreFunctions
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local UnBan, PermRank = HDAdminMain.warnings.UnBan, HDAdminMain.warnings.PermRank
local MenuTemplates = HDAdminMain.gui.MenuTemplates
local v1 = HDAdminMain:GetModule("Signal").new()
local n1 = 1

local function setupOriginalZIndex(p1, p2) -- line: 22
    for _, descendant in pairs(p1:GetDescendants()) do
        if descendant:IsA("GuiObject") and descendant:FindFirstChild("OriginalZIndex") == nil then
            local IntValue = Instance.new("IntValue")

            IntValue.Name = "OriginalZIndex"

            local ZIndex = descendant.ZIndex

            if p2 then
                ZIndex += 10000
            end

            IntValue.Value = ZIndex
            IntValue.Parent = descendant
        end
    end
end

local function updateZIndex(_, p4) -- line: 36
    -- upvalues: HDAdminMain (copy)
    for v2, v3 in pairs(HDAdminMain.commandMenus) do
        for _, descendant in pairs(v3:GetDescendants()) do
            if descendant:IsA("GuiObject") and descendant:FindFirstChild("OriginalZIndex") and (not p4 or v3 == p4) then
                descendant.ZIndex = descendant.OriginalZIndex.Value + (v2 - 1) * 10 - 1000
            end
        end
    end
end

function t1.CheckPromptRank(_, p6) -- line: 51
    -- upvalues: HDAdminMain (copy)
    local v4 = HDAdminMain:GetModule("cf"):GetGamepasses()[tostring(p6)]
    local v5

    if v4 then
        for _, v6 in pairs(v4) do
            v5 = v6
            break
        end
    end

    if not v5 then
        return
    end

    local _, GamepassId = v5.Name, v5.GamepassId

    task.defer(function() -- line: 65
        -- upvalues: GamepassId (copy), HDAdminMain (copy)
        HDAdminMain.marketplaceService:PromptGamePassPurchase(HDAdminMain.player, GamepassId)
    end)
end

local v7

function t1.GetGamepasses(_) -- line: 72
    -- upvalues: HDAdminMain (copy), v7 (ref)
    if v7 then
        return v7
    end

    local v8 = HDAdminMain.signals.RetrieveGamepasses:InvokeServer()

    if v8 then
        v7 = v8

        return v8
    end
end

function t1.ReplicateEffect(_, p9, p10) -- line: 83
    -- upvalues: HDAdminMain (copy)
    HDAdminMain.signals.ReplicateEffect:FireServer(p9, p10)
end

local v9, Rank

function t1.GetRankChangedSignal(_) -- line: 89
    -- upvalues: HDAdminMain (copy), v9 (ref)
    v9 = v9 or HDAdminMain:GetModule("Signal").new()

    return v9
end

function t1.WaitForLoadedRank(_) -- line: 98
    -- upvalues: t1 (copy), Rank (ref)
    if Rank then
        return Rank
    end

    return t1:GetRankChangedSignal():Wait()
end

function t1.RankChangedUpdater(_) -- line: 106
    -- upvalues: t1 (copy), HDAdminMain (copy), Rank (ref)
    task.defer(function() -- line: 107
        -- upvalues: t1 (copy), HDAdminMain (copy), Rank (ref)
        if HDAdminMain.initialized then
            repeat
                task.wait(0.5)
            until HDAdminMain.initialized
        end

        local RankChangedSignal = t1:GetRankChangedSignal()
        local Rank2 = HDAdminMain.pdata.Rank

        Rank = Rank2
        RankChangedSignal:Fire(Rank2)
        HDAdminMain:GetModule("PageAbout"):UpdateRankName()
        HDAdminMain:GetModule("GUIs"):DisplayPagesAccordingToRank(true)
        HDAdminMain:GetModule("PageCommands"):CreateCommands()
        t1:UpdateIconVisiblity()
    end)
end

function t1.UpdateIconVisiblity(_) -- line: 124
    -- upvalues: HDAdminMain (copy)
    local v10 = HDAdminMain.settings.RankRequiredToViewDashboardIcon or HDAdminMain.settings.RankRequiredToViewIcon
    local v11 = HDAdminMain.settings.RankRequiredToViewCommandsIcon or HDAdminMain.settings.RankRequiredToViewIcon
    local v12 = HDAdminMain.pdata.Rank or 0
    local v13, v14

    if v10 <= v12 then
        v13 = true
        v14 = false
    else
        v14 = v11 <= v12
        v13 = false
    end

    local TopbarIcons = HDAdminMain:GetModule("TopbarIcons")
    local Dashboard, Commands = TopbarIcons.Dashboard, TopbarIcons.Commands

    Dashboard:setEnabled(v13)
    Commands:setEnabled(v14)
end

function t1.DeactivateCommand(_, p16) -- line: 142
    -- upvalues: HDAdminMain (copy)
    HDAdminMain.commandsAllowedToUse[p16] = nil
    HDAdminMain.commandsActive[p16] = nil

    if not HDAdminMain.commandsToDisableCompletely[p16] then
        local v15 = HDAdminMain.gui:FindFirstChild("CommandMenu" .. p16)

        HDAdminMain:GetModule("cf"):DestroyCommandMenuFrame(v15)
    end
end

function t1.EndCommand(_, p18) -- line: 151
    -- upvalues: HDAdminMain (copy)
    HDAdminMain.commandsActive[p18] = nil
    HDAdminMain:GetModule("cf"):UpdateCommandMenu(p18)
end

function t1.ActivateClientCommand(_, p20, p21) -- line: 156
    -- upvalues: HDAdminMain (copy)
    if not HDAdminMain.commandsAllowedToUse[p20] or HDAdminMain.commandsActive[p20] or p21 and p21.DontForceActivate and HDAdminMain.gui:FindFirstChild("CommandMenu" .. p20) then
        return
    end

    HDAdminMain.commandsActive[p20] = true
    spawn(function() -- line: 160
        -- upvalues: p20 (copy), HDAdminMain (copy)
        HDAdminMain:GetModule("cf"):UpdateCommandMenu(p20)

        local v16 = HDAdminMain:GetModule("ClientCommands")[p20]

        if v16 then
            local Activate = v16.Activate

            if Activate then
                Activate(v16)
            end
        end

        HDAdminMain.commandsActive[p20] = nil
    end)
end

function t1.GetCF(_, p23, p24) -- line: 175
    local _CFrame = p23.CFrame
    local v17 = CFrame.new(_CFrame.p)
    local v18, v19, v20 = (workspace.CurrentCamera.CFrame - workspace.CurrentCamera.CFrame.p):toEulerAnglesXYZ()
    local Angles = CFrame.Angles

    if p24 and v20 then
        v18 = v20
    end

    return v17 * Angles(v18, v19, v20)
end

function t1.GetNextMovement(_, p26, p27) -- line: 183
    -- upvalues: t1 (copy), HDAdminMain (copy)
    local v21 = Vector3.new()
    local t2 = {
        Left = Vector3.new(-1, 0, 0),
        Right = Vector3.new(1, 0, 0),
        Forwards = Vector3.new(0, 0, -1),
        Backwards = Vector3.new(0, 0, 1),
        Up = Vector3.new(0, 1, 0),
        Down = Vector3.new(0, -1, 0)
    }

    if HDAdminMain.device == "Computer" then
        for _, v23 in pairs(HDAdminMain.movementKeysPressed) do
            local v24 = t2[v23]

            if v24 then
                v21 += v24
            end
        end
    else
        local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid()
        local HRP = HDAdminMain:GetModule("cf"):GetHRP()

        if Humanoid and HRP then
            local MoveDirection = Humanoid.MoveDirection

            for _, v26 in pairs(t2) do
                if ((t1:GetCF(HRP, true) * CFrame.new(v26) - HRP.CFrame.p).p - MoveDirection).magnitude <= 1.05 and MoveDirection ~= Vector3.new(0, 0, 0) then
                    v21 += v26
                end
            end
        end
    end

    return CFrame.new(v21 * p27 * p26), v21
end

function t1.GetAssetImage(_, p29) -- line: 220
    return "https://www.roblox.com/asset-thumbnail/image?assetId=" .. p29 .. "&width=420&height=420&format=png"
end

function t1.GetUserImage(_, p31) -- line: 224
    return "https://www.roblox.com/headshot-thumbnail/image?userId=" .. p31 .. "&width=420&height=420&format=png"
end

function t1.ShowPermRankedUser(_, p33) -- line: 228
    -- upvalues: t1 (copy), HDAdminMain (copy), PermRank (copy)
    local v27 = p33[1]
    local v28 = p33[2]
    local v29 = p33[3]

    PermRank.PlrName.Text = v27
    PermRank.PlrImage.Image = t1:GetUserImage(v28)
    PermRank.RankedBy.TextLabel.Text = HDAdminMain:GetModule("cf"):GetName(v29)
    HDAdminMain:GetModule("cf"):ShowWarning("PermRank")
end

function t1.ShowBannedUser(_, p35) -- line: 236
    -- upvalues: t1 (copy), HDAdminMain (copy), UnBan (copy)
    local v30 = p35[1]
    local v31 = p35[2]
    local v32 = p35[3]
    local v33 = p35[4]
    local TextLabel = UnBan.Reason.TextLabel

    UnBan.PlrName.Text = v30
    UnBan.PlrImage.Image = t1:GetUserImage(v31)
    UnBan.BannedBy.TextLabel.Text = HDAdminMain:GetModule("cf"):GetName(v33)
    TextLabel.Text = "'" .. v32 .. "'"

    if TextLabel.Text == "" or TextLabel.Text == " " then
        TextLabel.Text = "Empty"
        TextLabel.Font = Enum.Font.SourceSansItalic
    else
        TextLabel.Font = Enum.Font.SourceSans
    end

    HDAdminMain:GetModule("cf"):ShowWarning("UnBan")
end

function t1.ShowWarning(_, p37) -- line: 252
    -- upvalues: HDAdminMain (copy)
    for _, child in pairs(HDAdminMain.warnings:GetChildren()) do
        if child.Name == p37 then
            child.Visible = true
            HDAdminMain.warnings.Visible = true
        else
            child.Visible = false
        end
    end
end

function t1.SetCameraSubject(_, p39) -- line: 263
    -- upvalues: HDAdminMain (copy)
    local Face = HDAdminMain:GetModule("cf"):GetFace()

    if not Face then
        return
    end

    local Transparency = Face.Transparency

    HDAdminMain.camera.CameraSubject = p39
    Face.Transparency = Transparency
end

function t1.DestroyCommandMenuFrame(_, p41) -- line: 272
    -- upvalues: HDAdminMain (copy)
    if not p41 then
        return
    end

    for v34, v35 in pairs(HDAdminMain.commandMenus) do
        if v35 == p41 then
            table.remove(HDAdminMain.commandMenus, v34)
        end
    end

    p41:Destroy()
end

function t1.UpdateCommandMenu(_, p43, p44) -- line: 283
    -- upvalues: HDAdminMain (copy)
    local v36 = if p44 == nil or p44.Parent == nil then HDAdminMain.gui:FindFirstChild("CommandMenu" .. p43) else p44

    if v36 then
        local MainFrame = v36.MainFrame

        if MainFrame:FindFirstChild("Status") then
            if HDAdminMain.commandsToDisableCompletely[p43] and HDAdminMain.commandsAllowedToUse[p43] or HDAdminMain.commandsActive[p43] then
                MainFrame.Status.TextLabel.Text = "On"
                MainFrame.Status.TextLabel.TextColor3 = Color3.fromRGB(0, 225, 0)
                MainFrame.ChangeStatus.TextLabel.Text = "DISABLE"
            else
                MainFrame.Status.TextLabel.Text = "Off"
                MainFrame.Status.TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                MainFrame.ChangeStatus.TextLabel.Text = "ENABLE"
            end
        end
    end
end

function t1.CreateNewCommandMenu(_, p46, p47, p48, p49, _) -- line: 303
    -- upvalues: t1 (copy), HDAdminMain (copy), MenuTemplates (copy), v1 (copy), n1 (ref), setupOriginalZIndex (copy), updateZIndex (copy)
    local MainFrame = {
        4, 5, 8, 11, 12, 13, 14, 16,
        18
    }
    local DragBar = {
        4
    }
    local t3 = {
        17, 5, 6, 7, 9, 12, 13, 14,
        16, 18
    }
    local v37 = tonumber(p48)
    local v38 = HDAdminMain:GetModule("cf"):FindValue(MainFrame, v37)
    local v39 = HDAdminMain:GetModule("cf"):FindValue(DragBar, v37)
    local v40 = HDAdminMain:GetModule("cf"):FindValue(t3, v37)
    local v41 = "CommandMenu" .. p46

    if v39 then
        v41 = "CommandMenu" .. p46 .. n1
        n1 += 1
    end

    v39 = HDAdminMain.gui:FindFirstChild(v41)

    local v42 = v39

    if v39 and v40 then
        v39:Destroy()
        v42 = nil
        v39 = nil
    end

    if not v39 then
        DragBar = MenuTemplates["Template" .. v37]
        MainFrame = DragBar.MainFrame
        v39 = DragBar:Clone()
        v42 = v39
        v39.Name = v41
        DragBar = v39.DragBar

        local MainFrame2 = v39.MainFrame

        local function splitStringByCapitalLetters(p51) -- line: 330
            return p51:gsub("(%u)", " %1"):gsub("^%s", "")
        end

        local v43 = p46:gsub("(%u)", " %1"):gsub("^%s", ""):split(" ")

        for v44, v45 in pairs(v43) do
            v43[v44] = v45:lower():gsub("^%l", string.upper)
        end

        local v46 = table.concat(v43, " ")

        DragBar.Title.Text = v46
        HDAdminMain:GetModule("InputHandler"):MakeFrameDraggable(v39)
        DragBar.Close.MouseButton1Down:Connect(function() -- line: 344
            -- upvalues: v38 (copy), v42 (ref), t1 (copy)
            if v38 then
                t1:DestroyCommandMenuFrame(v42)
            else
                v42.Visible = false
            end
        end)

        local Scale = MainFrame2.Position.Y.Scale
        local v48 = -(1 - DragBar.Size.Y.Scale - Scale)
        local Minimise = DragBar:FindFirstChild("Minimise")

        if Minimise then
            Minimise.MouseButton1Down:Connect(function() -- line: 355
                -- upvalues: MainFrame2 (copy), Scale (copy), v48 (copy), Minimise (copy), HDAdminMain (copy)
                if Minimise.TextLabel.Text == "-" then
                    HDAdminMain.tweenService:Create(MainFrame2, TweenInfo.new(0.5), {
                        Position = UDim2.new(0, 0, v48, -1)
                    }):Play()
                    Minimise.TextLabel.Text = "+"
                else
                    HDAdminMain.tweenService:Create(MainFrame2, TweenInfo.new(0.5), {
                        Position = UDim2.new(0, 0, Scale, 0)
                    }):Play()
                    Minimise.TextLabel.Text = "-"
                end
            end)
        end

        local function updateCanvasSize(p52, p53, p54) -- line: 368
            p52.CanvasSize = UDim2.new(0, 0, 0, p53.AbsolutePosition.Y - p54.AbsolutePosition.Y + p53.AbsoluteSize.Y)
        end

        local function selectToggle(p55, p56, p57) -- line: 372
            -- upvalues: HDAdminMain (copy)
            local v49 = p57[1]
            local v50 = p57[2]
            local v51 = p57[3]
            local v52 = p57[4]
            local v53 = p57[5]
            local v54 = if p55:FindFirstChild(p56) then p56 else v49[p55.Name]

            if p55.Name == "AC Server" and v54 == "All" and HDAdminMain.pdata.Rank < HDAdminMain.commandRanks.globalvote then
                HDAdminMain:GetModule("Notices"):Notice("Error", HDAdminMain.hdAdminCoreName, "Must be '" .. HDAdminMain:GetModule("cf"):GetRankName(HDAdminMain.commandRanks.globalvote) .. "' to use ;globalVote")
            else
                for _, child in pairs(p55:GetChildren()) do
                    if child:IsA("TextButton") then
                        v50(child, v54, p55)
                    end
                end

                if v52 and v53 then
                    v51.CanvasSize = UDim2.new(0, 0, 0, v52.AbsolutePosition.Y - v53.AbsolutePosition.Y + v52.AbsoluteSize.Y)
                end
            end
        end

        local function setupDefaultToggles(p58, p59, p60, p61, p62, p63, p64) -- line: 394
            -- upvalues: selectToggle (copy), HDAdminMain (copy)
            local v55 = false

            p60.Focused:Connect(function() -- line: 396
                -- upvalues: v55 (ref)
                v55 = true
            end)
            p60.FocusLost:Connect(function() -- line: 399
                -- upvalues: v55 (ref)
                wait()
                v55 = false
            end)

            for v56, _ in pairs(p58) do
                local v57 = p59[v56]

                for _, child in pairs(v57:GetChildren()) do
                    if child:IsA("TextButton") then
                        child.MouseButton1Down:Connect(function() -- line: 407
                            -- upvalues: p61 (copy), v55 (ref), v57 (copy), child (copy), selectToggle (copy)
                            if not v55 then
                                selectToggle(v57, child.Name, p61)
                            end
                        end)
                    end
                end

                p62(v57)
            end

            if p63 then
                for _, child in pairs(p63:GetChildren()) do
                    local TextBox = child:FindFirstChild("TextBox")

                    if TextBox then
                        local v58 = TextBox.Text

                        TextBox.Focused:Connect(function() -- line: 421
                            -- upvalues: v55 (ref)
                            v55 = true
                        end)
                        TextBox.FocusLost:connect(function(_) -- line: 424
                            -- upvalues: v55 (ref), child (copy), TextBox (copy), v58 (ref)
                            local v59 = tonumber(TextBox.Text)

                            if v59 then
                                v58 = if v59 < 0 then 0
                                    elseif child.Name == "Minutes" and v59 > 60 then 60
                                    elseif child.Name == "Hours" and v59 > 24 then 24
                                    elseif child.Name == "Days" and v59 > 1E+05 then 1E+05
                                    else v59
                            end

                            TextBox.Text = v58
                            wait()
                            v55 = false
                        end)
                    end
                end
            end

            if not p64 then
                return
            end

            local v60 = string.lower(p64)
            local v61 = p64

            for _, v62 in pairs(HDAdminMain.qualifiers) do
                if v62 == v60 then
                    v61 = v62
                    break
                end

                v61 = p64
            end

            if not v61 then
                for _, child in pairs(HDAdminMain.players:GetChildren()) do
                    if string.sub(string.lower(child.Name), 1, #v60) == v60 then
                        v61 = child.Name
                        break
                    end
                end
            end

            p60.Text = v61 or ""
        end

        local function setupFinalResult(p66, p67, p68, p69, p70, p71) -- line: 466
            -- upvalues: t1 (copy), HDAdminMain (copy)
            local FinalResult = p66.FinalResult
            local Frame = FinalResult.Frame
            local _, Loading, Broadcast = Frame.Example, Frame.Loading, Frame.Broadcast

            FinalResult.Visible = false
            Frame.CloseX.MouseButton1Down:Connect(function() -- line: 473
                -- upvalues: FinalResult (copy)
                FinalResult.Visible = false
            end)
            Broadcast.MouseButton1Down:Connect(function() -- line: 476
                -- upvalues: p66 (copy), p71 (copy), Loading (copy), Broadcast (copy), t1 (copy), HDAdminMain (copy)
                Loading.Visible = true
                Broadcast.Visible = false

                local v65, v66 = p71()

                if v65 ~= false or not v66 then
                    t1:DestroyCommandMenuFrame(p66)
                else
                    Loading.Visible = false
                    Broadcast.Visible = true
                    HDAdminMain:GetModule("Notices"):Notice("Error", HDAdminMain.hdAdminCoreName, (("Request failed: %*"):format((tostring(v66)))))
                end
            end)
            p67.MouseButton1Down:Connect(function() -- line: 488
                -- upvalues: p67 (copy), p68 (copy), p69 (copy), p70 (copy)
                p68.Visible = true
                p67.Visible = false

                local v67 = p69()

                if type(v67) == "table" then
                    p70(v67)
                else
                    local v68 = tostring(v67) or "Error"

                    p68.TextLabel.Text = v68
                    wait(1)
                    p68.TextLabel.Text = "Loading..."
                end

                p68.Visible = false
                p67.Visible = true
            end)
        end

        local function setupPollResults(p72, p73) -- line: 505
            -- upvalues: t1 (copy), HDAdminMain (copy)
            local AnswerTemplate = p72.AnswerTemplate

            AnswerTemplate.Visible = false
            p72.Question.TextLabel.Text = p73.Question

            for _, child in pairs(p72:GetChildren()) do
                if child:IsA("TextButton") and child ~= AnswerTemplate then
                    child:Destroy()
                end
            end

            for v69, v70 in pairs(p73.Answers) do
                local clone = AnswerTemplate:Clone()

                clone.Visible = true
                clone.Name = "Answer" .. v69
                clone.TextLabel.Text = v69 .. ". " .. v70
                clone.BackgroundColor3 = t1:GetLabelBackgroundColor(v69)

                local Fade = clone.Fade

                if p73.Remote then
                    clone.MouseButton1Up:Connect(function() -- line: 524
                        -- upvalues: p72 (copy), p73 (copy), v69 (copy)
                        p72.Parent.Parent.Visible = false

                        local function v71() -- line: 526
                            -- upvalues: p73 (copy), v69 (copy)
                            p73.Remote:FireServer(v69)
                        end

                        pcall(v71)
                    end)
                end

                clone.InputBegan:Connect(function(_) -- line: 529
                    -- upvalues: Fade (copy), HDAdminMain (copy)
                    HDAdminMain.tweenService:Create(Fade, TweenInfo.new(0.2), {
                        BackgroundTransparency = 0.8
                    }):Play()
                end)
                clone.InputEnded:Connect(function(_) -- line: 532
                    -- upvalues: Fade (copy), HDAdminMain (copy)
                    HDAdminMain.tweenService:Create(Fade, TweenInfo.new(0.2), {
                        BackgroundTransparency = 1
                    }):Play()
                end)
                clone.Parent = p72
            end

            spawn(function() -- line: 538
                -- upvalues: p72 (copy), p73 (copy)
                wait(0.1)

                local v72 = p72["Answer" .. #p73.Answers]
                local Question = p72.Question

                p72.CanvasSize = UDim2.new(0, 0, 0, v72.AbsolutePosition.Y - Question.AbsolutePosition.Y + v72.AbsoluteSize.Y)
            end)
        end

        local v73, v74

        if v37 == 1 or v37 == 17 then
            v73 = UDim2.new(1, -255, 1, -155)

            if HDAdminMain.device ~= "Mobile" then
                local v75 = v42

                if v75.Position ~= v73 then
                    local v76 = v42

                    v76.Position = v73
                    v76.Size = UDim2.new(0, 250, 0, 150)
                end
            end

            v74 = false
        else
            v74 = true
        end

        if v74 then
            if v37 == 2 then
                if p46 == "cmdbar2" then
                    DragBar.Title.Text = "Cmdbar2"
                end

                v74 = false
            else
                v74 = true
            end

            local v77

            if v74 then
                if v37 == 3 then
                    if p46 == "cmdbar2" then
                        DragBar.Title.Text = "Cmdbar2"
                    end

                    v74 = false
                else
                    v74 = true
                end

                if v74 then
                    if v37 == 4 then
                        v73 = p47[1]

                        local v78 = p47[2]

                        DragBar.Title.Text = "Message from " .. v73.Name
                        MainFrame2.MessageFrame.Message.Text = v78
                        v78 = MainFrame2:FindFirstChild("ReplyFrame")

                        local Send = MainFrame2:FindFirstChild("Send")

                        if v78 then
                            v78.Visible = false
                        end

                        if Send then
                            Send.Visible = false
                        end
                    elseif v37 == 5 then
                        v77 = MainFrame.ScrollFrame.AbsoluteSize.Y / 11

                        local v79 = math.ceil(v77)
                        local Template = MainFrame.ScrollFrame.Template
                        local v80 = v79 / 3
                        local ScrollFrame, LoadMore = MainFrame2.ScrollFrame, MainFrame2.LoadMore
                        local Displaying, Load = LoadMore.Displaying, LoadMore.Load

                        ScrollFrame.Template:Destroy()

                        local gui = HDAdminMain.gui

                        v42.Parent = gui

                        local function getLabelText(p76) -- line: 847
                            local message, timeAdded = p76.message, p76.timeAdded
                            local v81 = os.date("*t", timeAdded)
                            local speakerName = p76.speakerName
                            local hour, min = v81.hour, v81.min

                            if hour < 10 then
                                hour = "0" .. hour
                            end

                            if min < 10 then
                                min = "0" .. min
                            end

                            return "[" .. hour .. ":" .. min .. "] " .. speakerName .. ": " .. message
                        end

                        local t4 = {}
                        local n2 = 0
                        local n3 = 0

                        local function displayElements(p77, p78) -- line: 866
                            -- upvalues: v79 (copy), ScrollFrame (copy), LoadMore (copy), Displaying (copy), t4 (ref), n2 (ref), n3 (ref), HDAdminMain (copy)
                            n2 = math.min(p77 + p78 - 1, #t4)

                            local v84 = n2

                            for i = p77, v84 do
                                local v85 = t4[i]
                                local TextLabel = v85.TextLabel
                                local X = HDAdminMain.textService:GetTextSize(TextLabel.Text, tonumber(TextLabel.TextSize), TextLabel.Font, Vector2.new(1e999, v79)).X

                                if n3 < X then
                                    n3 = X
                                end

                                v85.Parent = ScrollFrame
                            end

                            Displaying.Text = ("%d/%d"):format(n2, #t4)

                            local v87 = n2
                            local v86 = v87 < #t4

                            LoadMore.Visible = v86
                            ScrollFrame.Size = v86 and UDim2.new(1, 0, 0.84, 0) or UDim2.new(1, 0, 0.92, 0)
                            ScrollFrame.CanvasSize = UDim2.new(0, n3, 0, n2 * v79)
                        end

                        Load.MouseButton1Click:Connect(function() -- line: 884
                            -- upvalues: n2 (ref), displayElements (copy)
                            displayElements(n2 + 1, 20)
                        end)

                        local function clearLogElements() -- line: 887
                            -- upvalues: ScrollFrame (copy), Displaying (copy), Load (copy), t4 (ref), n2 (ref), n3 (ref)
                            t4 = {}

                            for _, child in pairs(ScrollFrame:GetChildren()) do
                                if child.Name ~= "UIListLayout" then
                                    child:Destroy()
                                end
                            end

                            Displaying.Text = "0/0"
                            n2 = 0
                            n3 = 0
                            Load.Visible = true
                        end

                        local function updateLog(p79) -- line: 899
                            -- upvalues: v79 (copy), Template (copy), v80 (copy), t4 (ref), displayElements (copy), clearLogElements (copy), t1 (copy)
                            clearLogElements()

                            for v89, v90 in pairs(p79) do
                                local clone = Template:Clone()
                                local TextLabel = clone.TextLabel
                                local message, timeAdded = v90.message, v90.timeAdded
                                local v91 = os.date("*t", timeAdded)
                                local speakerName = v90.speakerName
                                local hour, min = v91.hour, v91.min

                                if hour < 10 then
                                    hour = "0" .. hour
                                end

                                if min < 10 then
                                    min = "0" .. min
                                end

                                TextLabel.Text = "[" .. hour .. ":" .. min .. "] " .. speakerName .. ": " .. message
                                clone.BackgroundColor3 = t1:GetLabelBackgroundColor(v89)
                                clone.Visible = true
                                clone.Name = "Record" .. v89
                                clone.Size = UDim2.new(1, 0, 0, v79)
                                TextLabel.Position = UDim2.new(0, v80, 0.5, 0)
                                TextLabel.Size = UDim2.new(1, -v80 * 2, TextLabel.Size.Y.Scale, 0)

                                local t5 = t4

                                t5[#t4 + 1] = clone
                            end

                            displayElements(1, 20)
                        end

                        updateLog(p47)

                        local v92 = true
                        local TextBox = MainFrame2.SearchBar.Frame.TextBox

                        TextBox.FocusLost:connect(function(_) -- line: 921
                            -- upvalues: p47 (copy), ScrollFrame (copy), updateLog (copy), v92 (ref), TextBox (copy), HDAdminMain (copy), setupOriginalZIndex (copy), updateZIndex (copy)
                            if not v92 then
                                return
                            end

                            v92 = false

                            local v93 = string.lower(TextBox.Text)
                            local t6 = {}

                            for _, v94 in pairs(p47) do
                                local lower = string.lower
                                local message, timeAdded = v94.message, v94.timeAdded
                                local v95 = os.date("*t", timeAdded)
                                local speakerName = v94.speakerName
                                local hour, min = v95.hour, v95.min

                                if hour < 10 then
                                    hour = "0" .. hour
                                end

                                if min < 10 then
                                    min = "0" .. min
                                end

                                local v96 = lower("[" .. hour .. ":" .. min .. "] " .. speakerName .. ": " .. message)

                                if string.find(v96, v93, 1, true) then
                                    table.insert(t6, v94)
                                end
                            end

                            updateLog(t6)
                            setupOriginalZIndex(ScrollFrame)
                            updateZIndex(HDAdminMain.commandMenus, ScrollFrame)
                            wait(0.5)
                            v92 = true
                        end)
                    elseif v37 == 6 then
                        local ScrollFrame = MainFrame2.ScrollFrame
                        local t7 = {
                            ["AG Server"] = "All",
                            ["AJ Length"] = "Infinite",
                            ["AHB Alts Decide"] = "Yes"
                        }
                        local t8 = {}
                        local SearchFrame = ScrollFrame["AC Target Player"].SearchFrame
                        local TextBox = SearchFrame.TextBox
                        local targetPlayer = p47.targetPlayer
                        local v97, v98, v99, v100 = ScrollFrame["AJA Time"], ScrollFrame["AA Space"], ScrollFrame["AZ Space"], ScrollFrame["AX Ban"]
                        local TextBox2 = ScrollFrame["AM Reason"].SearchFrame.TextBox
                        local v101, v102, v103 = ScrollFrame["AHA Alts Title"], ScrollFrame["AHB Alts Decide"], ScrollFrame["AHC Alts Space"]
                        local t9 = {
                            t7,
                            function(p81, p82, p83) -- line: 959
                                -- upvalues: t7 (copy), t8 (copy), v97 (copy), v101 (copy), v102 (copy), v103 (copy)
                                if p81.Name ~= p82 then
                                    p81.BackgroundTransparency = 0.8
                                    p81.TextLabel.TextColor3 = Color3.fromRGB(150, 150, 150)

                                    return
                                end

                                p81.BackgroundTransparency = 0.1
                                p81.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                                t8[p83.Name] = p82

                                if p83.Name == "AJ Length" then
                                    if p81.Name == "Time" then
                                        v97.Visible = true
                                    else
                                        v97.Visible = false
                                    end
                                elseif p83.Name == "AG Server" then
                                    local v104 = p81.Name == "All"

                                    v101.Visible = v104
                                    v102.Visible = v104
                                    v103.Visible = v104

                                    if not t8["AHB Alts Decide"] then
                                        t8["AHB Alts Decide"] = t7["AHB Alts Decide"]
                                    end
                                end
                            end,
                            ScrollFrame,
                            v99,
                            v98
                        }

                        setupDefaultToggles(t7, ScrollFrame, TextBox, t9, function(p84) -- line: 985
                            -- upvalues: p47 (copy), selectToggle (copy), t9 (copy)
                            if p84.Name == "AG Server" then
                                selectToggle(p84, p47.server, t9)
                            elseif p84.Name == "AJ Length" then
                                selectToggle(p84, p47.length, t9)
                            end
                        end, v97, targetPlayer)

                        local timeDetails = {
                            maxSuggestions = 3,
                            suggestionPos = 1,
                            suggestionDisplayed = 0,
                            forceExecute = false,
                            currentBarCommand = nil,
                            specificArg = "player",
                            mainParent = MainFrame2.Parent,
                            textBox = TextBox,
                            rframe = SearchFrame.ResultsFrame,
                            highlightColor = Color3.fromRGB(50, 50, 50),
                            otherColor = Color3.fromRGB(80, 80, 80),
                            suggestionLabels = {}
                        }

                        HDAdminMain:GetModule("CmdBar"):SetupTextbox(p46, timeDetails)
                        timeDetails = p47.timeDetails

                        if timeDetails then
                            timeDetails:gsub("%d+%a", function(p85) -- line: 1011
                                -- upvalues: v97 (copy), HDAdminMain (copy)
                                local v105 = tonumber(p85:match("%d+"))

                                if not v105 then
                                    return
                                end

                                local v106 = p85:match("%a")
                                local _, TimeAmount, TimeAmount2 = HDAdminMain:GetModule("cf"):GetTimeAmount(v106, v105)

                                v97[TimeAmount].TextBox.Text = TimeAmount2
                            end)
                        end

                        timeDetails = p47.reason

                        if timeDetails and timeDetails ~= "" and timeDetails ~= " " then
                            TextBox2.Text = timeDetails
                        end

                        v100.MouseButton1Down:Connect(function() -- line: 1026
                            -- upvalues: v42 (ref), t8 (copy), TextBox (copy), v97 (copy), TextBox2 (copy), t1 (copy), HDAdminMain (copy)
                            local Text = TextBox2.Text
                            local Text2 = TextBox.Text
                            local Text3 = v97.Minutes.TextBox.Text
                            local Text4 = v97.Hours.TextBox.Text
                            local Text5 = v97.Days.TextBox.Text
                            local t10 = {
                                server = t8["AG Server"],
                                length = t8["AJ Length"],
                                lengthTime = Text3 .. "m" .. Text4 .. "h" .. Text5 .. "d",
                                banAlts = t8["AHB Alts Decide"]
                            }

                            t1:DestroyCommandMenuFrame(v42)
                            HDAdminMain.signals.RequestCommandModification:InvokeServer(HDAdminMain.pdata.Prefix .. "directBan" .. HDAdminMain.pdata.SplitKey .. Text2 .. HDAdminMain.pdata.SplitKey .. Text, t10)
                        end)
                        spawn(function() -- line: 1034
                            -- upvalues: ScrollFrame (copy), v98 (copy), v99 (copy)
                            wait(0.1)
                            ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, v99.AbsolutePosition.Y - v98.AbsolutePosition.Y + v99.AbsoluteSize.Y)
                        end)
                    elseif v37 == 7 then
                        local v108 = MainFrame2.ScrollFrame

                        v77 = {
                            ["AG DisplayFrom"] = "Enabled"
                        }

                        local t11 = {}
                        local SearchFrame = v108["AJ MessageColor"].SearchFrame
                        local TextBox = SearchFrame.TextBox
                        local targetPlayer, targetPlayer2, v109 = v108["AX Submit"], v108["AZ Loading"], v108["AF Title"]
                        local TextBox2 = v108["AC MessageTitle"].SearchFrame.TextBox
                        local TextBox3 = v108["AM Message"].SearchFrame.TextBox
                        local t12 = {
                            v77,
                            function(p86, p87, p88) -- line: 1052
                                -- upvalues: t11 (copy)
                                if p86.Name ~= p87 then
                                    p86.BackgroundTransparency = 0.8
                                    p86.TextLabel.TextColor3 = Color3.fromRGB(150, 150, 150)

                                    return
                                end

                                p86.BackgroundTransparency = 0.1
                                p86.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                                t11[p88.Name] = p87
                            end,
                            v108
                        }

                        v109.TextLabel.Text = "Display 'From " .. HDAdminMain.player.Name .. "'"
                        setupDefaultToggles(v77, v108, TextBox, t12, function(p89) -- line: 1064
                            -- upvalues: selectToggle (copy), t12 (copy)
                            if p89.Name == "AG DisplayFrom" then
                                selectToggle(p89, "Enabled", t12)
                            end
                        end)

                        local t13 = {
                            maxSuggestions = 3,
                            suggestionPos = 1,
                            suggestionDisplayed = 0,
                            forceExecute = false,
                            currentBarCommand = nil,
                            specificArg = "color",
                            mainParent = MainFrame2.Parent,
                            textBox = TextBox,
                            rframe = SearchFrame.ResultsFrame,
                            highlightColor = Color3.fromRGB(50, 50, 50),
                            otherColor = Color3.fromRGB(80, 80, 80),
                            suggestionLabels = {}
                        }

                        HDAdminMain:GetModule("CmdBar"):SetupTextbox(p46, t13)

                        local FinalResult = v42.FinalResult
                        local Example = FinalResult.Frame.Example

                        v109 = function() -- line: 1090
                            -- upvalues: t11 (copy), TextBox (copy), TextBox2 (copy), TextBox3 (copy), HDAdminMain (copy)
                            local v110 = t11["AG DisplayFrom"] == "Enabled"

                            return (HDAdminMain.signals.RetrieveBroadcastData:InvokeServer({
                                Title = TextBox2.Text,
                                DisplayFrom = v110,
                                Color = TextBox.Text,
                                Message = TextBox3.Text
                            }))
                        end

                        v77 = function(p90) -- line: 1098
                            -- upvalues: FinalResult (copy), Example (copy), t1 (copy)
                            Example.Title.Text = p90.Title

                            local DisplayFrom = p90.DisplayFrom

                            Example.Pic.Visible = DisplayFrom
                            Example.SubTitle.Visible = DisplayFrom

                            if DisplayFrom then
                                Example.Pic.Image = t1:GetUserImage(p90.SenderId)
                                Example.SubTitle.Text = "From " .. p90.SenderName
                            end

                            Example.Desc.TextColor3 = Color3.new(p90.Color[1], p90.Color[2], p90.Color[3])
                            Example.Desc.Text = p90.Message
                            FinalResult.Visible = true
                        end

                        setupFinalResult(v42, targetPlayer, targetPlayer2, v109, v77, function() -- line: 1111
                            -- upvalues: HDAdminMain (copy)
                            return HDAdminMain.signals.ExecuteBroadcast:InvokeServer()
                        end)
                    elseif v37 == 8 then
                        local v111 = p47[1]

                        v77 = p47[2]

                        local Send = if not p47[3] then {} else nil

                        Send = DragBar.Mute

                        local TextLabel = Send.TextLabel
                        local Sound = Instance.new("Sound")

                        Sound.SoundId = "rbxassetid://" .. (HDAdminMain.pdata.Alert2SoundId or HDAdminMain.pdata.AlertSoundId)
                        Sound.Volume = HDAdminMain.pdata.AlertVolume
                        Sound.Pitch = HDAdminMain.pdata.AlertPitch
                        Sound.Looped = true
                        Sound.Parent = v42
                        Sound:Play()
                        DragBar.Title.Text = v111
                        MainFrame2.MessageFrame.Message.Text = v77
                        Send.MouseButton1Down:Connect(function() -- line: 1138
                            -- upvalues: TextLabel (copy), Sound (copy)
                            if TextLabel.Text == "🔊" then
                                TextLabel.Text = "🔇"
                                Sound:Pause()
                            else
                                TextLabel.Text = "🔊"
                                Sound:Play()
                            end
                        end)
                    elseif v37 == 9 then
                        local ScrollFrame = MainFrame2.ScrollFrame
                        local t14 = {
                            ["AC Server"] = "Current",
                            ["AG ShowResultsTo"] = "You"
                        }
                        local t15 = {}
                        local v112 = ScrollFrame["AD Target Player"]
                        local SearchFrame = v112.SearchFrame
                        local TextBox = SearchFrame.TextBox
                        local targetPlayer = p47.targetPlayer
                        local v113, v114, v115, v116 = ScrollFrame["AA Space"], ScrollFrame["AZ Space"], ScrollFrame["AZ Loading"], ScrollFrame["AX Submit"]
                        local TextBox2 = ScrollFrame["AP Question"].SearchFrame.TextBox
                        local t16 = {
                            t14,
                            function(p91, p92, p93) -- line: 1164
                                -- upvalues: t15 (copy), v112 (copy)
                                local Name = p93.Name
                                local v117 = p91.Name == p92
                                local v118

                                if v117 then
                                    p91.BackgroundTransparency = 0.1
                                    p91.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                                    t15[p93.Name] = p92
                                    v118 = Name == "AC Server"
                                else
                                    p91.BackgroundTransparency = 0.8
                                    p91.TextLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
                                end

                                if (not v117 or v118) and v117 then
                                    if p91.Name == "Current" then
                                        v112.Visible = true
                                    else
                                        v112.Visible = false
                                    end
                                end
                            end,
                            ScrollFrame,
                            v114,
                            v113
                        }

                        setupDefaultToggles(t14, ScrollFrame, TextBox, t16, function(p94) -- line: 1183
                            -- upvalues: p47 (copy), selectToggle (copy), t14 (copy), t16 (copy)
                            if p94.Name == "AC Server" then
                                selectToggle(p94, p47.server, t16)
                            elseif t14[p94.Name] then
                                selectToggle(p94, t14[p94.Name], t16)
                            end
                        end, nil, targetPlayer)

                        local v119 = {
                            maxSuggestions = 3,
                            suggestionPos = 1,
                            suggestionDisplayed = 0,
                            forceExecute = false,
                            currentBarCommand = nil,
                            specificArg = "player",
                            mainParent = MainFrame2.Parent,
                            textBox = TextBox,
                            rframe = SearchFrame.ResultsFrame,
                            highlightColor = Color3.fromRGB(50, 50, 50),
                            otherColor = Color3.fromRGB(80, 80, 80),
                            suggestionLabels = {}
                        }

                        HDAdminMain:GetModule("CmdBar"):SetupTextbox(p46, v119)
                        v119 = p47.question

                        if v119 and v119 ~= "" and v119 ~= " " then
                            TextBox2.Text = v119
                        end

                        local v120 = ScrollFrame["AS Answer"]

                        targetPlayer = ScrollFrame["AT AddAnswer"]

                        local t17 = {}

                        v120.Visible = false

                        local function removeAnswerBox(p95) -- line: 1216
                            -- upvalues: ScrollFrame (copy), v113 (copy), v114 (copy), t17 (copy)
                            for v121, v122 in pairs(t17) do
                                if v122 == p95 then
                                    table.remove(t17, v121)
                                    break
                                end
                            end

                            p95:Destroy()
                            ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, v114.AbsolutePosition.Y - v113.AbsolutePosition.Y + v114.AbsoluteSize.Y)
                        end

                        local function createAnswerBox() -- line: 1226
                            -- upvalues: ScrollFrame (copy), v113 (copy), v114 (copy), v120 (copy), t17 (copy), removeAnswerBox (copy)
                            local clone = v120:Clone()

                            clone.Visible = true
                            clone.Parent = ScrollFrame
                            clone.RemoveBox.MouseButton1Down:Connect(function() -- line: 1230
                                -- upvalues: clone (copy), removeAnswerBox (copy)
                                removeAnswerBox(clone)
                            end)
                            table.insert(t17, clone)
                            ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, v114.AbsolutePosition.Y - v113.AbsolutePosition.Y + v114.AbsoluteSize.Y)

                            return clone
                        end

                        local CmdBar = p47.answers

                        if type(CmdBar) == "table" then
                            for _, v123 in pairs(CmdBar) do
                                if v123 and v123 ~= "" and v123 ~= " " then
                                    createAnswerBox().SearchFrame.TextBox.Text = v123

                                    if #t17 >= 10 then
                                        break
                                    end
                                end
                            end
                        end

                        targetPlayer.Add.MouseButton1Down:Connect(function() -- line: 1249
                            -- upvalues: ScrollFrame (copy), t17 (copy), createAnswerBox (copy), HDAdminMain (copy)
                            if #t17 >= 10 then
                                HDAdminMain:GetModule("Notices"):Notice("Error", HDAdminMain.hdAdminCoreName, "Cannot exceed " .. 10 .. " answers!")
                            else
                                local v124 = createAnswerBox()

                                ScrollFrame.CanvasPosition = Vector2.new(0, ScrollFrame.CanvasPosition.Y + v124.AbsoluteSize.Y)
                            end
                        end)

                        local TextBox3 = ScrollFrame["AC VoteTime"].SearchFrame.TextBox
                        local v125 = TextBox3.Text

                        TextBox3.FocusLost:connect(function(_) -- line: 1261
                            -- upvalues: TextBox3 (copy), v125 (ref)
                            local v126 = tonumber(TextBox3.Text)

                            if v126 then
                                if v126 < 1 then
                                    v126 = 1
                                elseif v126 > 60 then
                                    v126 = 60
                                end
                            else
                                v126 = v125
                            end

                            TextBox3.Text = v126
                            v125 = v126
                        end)
                        spawn(function() -- line: 1276
                            -- upvalues: ScrollFrame (copy), v113 (copy), v114 (copy)
                            wait(0.1)
                            ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, v114.AbsolutePosition.Y - v113.AbsolutePosition.Y + v114.AbsoluteSize.Y)
                        end)

                        local FinalResult = v42.FinalResult
                        local Example = FinalResult.Frame.Example

                        setupFinalResult(v42, v116, v115, function() -- line: 1285
                            -- upvalues: t15 (copy), TextBox (copy), TextBox2 (copy), t17 (copy), TextBox3 (copy), HDAdminMain (copy)
                            local Text = TextBox3.Text
                            local Text2 = TextBox2.Text
                            local v127, v128 = t15["AC Server"], t15["AG ShowResultsTo"]
                            local v129 = TextBox.Text:gsub(" ", function(_) -- line: 1290
                                return ""
                            end)
                            local t18 = {}

                            for _, v130 in pairs(t17) do
                                table.insert(t18, v130.SearchFrame.TextBox.Text)
                            end

                            return (HDAdminMain.signals.RetrievePollData:InvokeServer({
                                VoteTime = Text,
                                Question = Text2,
                                Answers = t18,
                                Server = v127,
                                ShowResultsTo = v128,
                                PlayerArg = v129
                            }))
                        end, function(p98) -- line: 1300
                            -- upvalues: setupPollResults (copy), FinalResult (copy), Example (copy)
                            setupPollResults(Example, p98)
                            FinalResult.Visible = true
                        end, function() -- line: 1304
                            -- upvalues: HDAdminMain (copy)
                            return HDAdminMain.signals.ExecutePoll:InvokeServer()
                        end)
                    elseif v37 == 10 then
                        HDAdminMain.audio.Notice:Play()

                        local ScrollFrame = MainFrame2.ScrollFrame

                        v77 = ScrollFrame.Question.TextLabel

                        local Title = DragBar.Title
                        local VoteTime = p47.VoteTime
                        local v131 = VoteTime + 1

                        setupPollResults(ScrollFrame, p47)
                        v77.Text = p47.Question
                        coroutine.wrap(function() -- line: 1323
                            -- upvalues: p47 (copy), v42 (ref), Title (copy), VoteTime (copy), v131 (copy), t1 (copy)
                            for i = 1, VoteTime do
                                Title.Text = p47.SenderName .. "'s Poll (" .. v131 - i .. ")"
                                wait(1)
                            end

                            t1:DestroyCommandMenuFrame(v42)
                        end)()
                    elseif v37 == 11 then
                        HDAdminMain.audio.Notice:Play()

                        local v133 = HDAdminMain:GetModule("cf"):RandomiseTable({
                            Color3.fromRGB(220, 30, 30),
                            Color3.fromRGB(220, 93, 29),
                            Color3.fromRGB(188, 161, 23),
                            Color3.fromRGB(107, 186, 22),
                            Color3.fromRGB(19, 179, 46),
                            Color3.fromRGB(20, 197, 197),
                            Color3.fromRGB(24, 120, 255),
                            Color3.fromRGB(101, 24, 255),
                            Color3.fromRGB(217, 24, 255),
                            Color3.fromRGB(255, 24, 128)
                        })
                        local ScrollFrame = MainFrame2.ScrollFrame
                        local Send = ScrollFrame.Question.TextLabel
                        local SearchFrame = DragBar.Title

                        Send.Text = p47.Question
                        SearchFrame = ScrollFrame.ResultTemplate
                        SearchFrame.Visible = false
                        Send = #p47.Results

                        for v134, v135 in pairs(p47.Results) do
                            local clone = SearchFrame:Clone()

                            clone.Visible = true
                            clone.Name = "Answer" .. v134
                            clone.Bar.BackgroundColor3 = v133[v134]

                            local v136 = v134 .. ". " .. v135.Answer .. " ("
                            local v137 = v136

                            if v134 == Send then
                                v136 = v135.Answer .. " ("
                                v137 = v136
                                clone.Bar.BackgroundColor3 = Color3.fromRGB(175, 175, 175)
                            end

                            clone.TextLabel.Text = v136 .. "0)"
                            clone.BackgroundColor3 = t1:GetLabelBackgroundColor(v134)
                            clone.Bar.Size = UDim2.new(0, 0, 1, 0)
                            delay((v134 - 1) / 10, function() -- line: 1369
                                -- upvalues: clone (copy), v135 (copy), v137 (ref), HDAdminMain (copy)
                                local v138 = TweenInfo.new(2, Enum.EasingStyle.Quart)
                                local IntValue = Instance.new("IntValue")

                                IntValue.Value = 0
                                HDAdminMain.tweenService:Create(clone.Bar, v138, {
                                    Size = UDim2.new(v135.Percentage, 0, 1, 0)
                                }):Play()
                                HDAdminMain.tweenService:Create(IntValue, v138, {
                                    Value = v135.Votes
                                }):Play()
                                IntValue.Changed:Connect(function(p99) -- line: 1376
                                    -- upvalues: clone (copy), v137 (ref)
                                    clone.TextLabel.Text = v137 .. p99 .. ")"
                                end)
                                wait(2)
                                IntValue:Destroy()
                            end)
                            clone.Parent = ScrollFrame
                        end

                        spawn(function() -- line: 1384
                            -- upvalues: p47 (copy), ScrollFrame (copy)
                            wait(0.1)

                            local v139 = ScrollFrame["Answer" .. #p47.Answers]
                            local Question = ScrollFrame.Question

                            ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, v139.AbsolutePosition.Y - Question.AbsolutePosition.Y + v139.AbsoluteSize.Y)
                        end)
                    elseif v37 == 12 then
                        local ScrollFrame = MainFrame2.ScrollFrame
                        local t19 = {
                            ["AC Server"] = "Current"
                        }
                        local t20 = {}
                        local v140 = ScrollFrame["AD Target Player"]
                        local SearchFrame = v140.SearchFrame
                        local TextBox = SearchFrame.TextBox
                        local targetPlayer = p47.targetPlayer
                        local v141, v142, v143, v144 = ScrollFrame["AA Space"], ScrollFrame["AZ Space"], ScrollFrame["AX Space"], ScrollFrame["AZ Loading"]
                        local v145 = ScrollFrame["AX Submit"]
                        local TextBox2 = ScrollFrame["AG MessageTitle"].SearchFrame.TextBox
                        local TextBox3 = ScrollFrame["AM Message"].SearchFrame.TextBox
                        local t21 = {
                            t19,
                            function(p100, p101, p102) -- line: 1408
                                -- upvalues: t20 (copy), v140 (copy), v143 (copy)
                                local Name = p102.Name
                                local v146 = p100.Name == p101
                                local v147

                                if v146 then
                                    p100.BackgroundTransparency = 0.1
                                    p100.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                                    t20[p102.Name] = p101
                                    v147 = Name == "AC Server"
                                else
                                    p100.BackgroundTransparency = 0.8
                                    p100.TextLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
                                end

                                if (not v146 or v147) and v146 then
                                    if p100.Name == "Current" then
                                        v140.Visible = true
                                        v143.Visible = false
                                    else
                                        v140.Visible = false
                                        v143.Visible = true
                                    end
                                end
                            end,
                            ScrollFrame,
                            v142,
                            v141
                        }

                        setupDefaultToggles(t19, ScrollFrame, TextBox, t21, function(p103) -- line: 1429
                            -- upvalues: p47 (copy), selectToggle (copy), t19 (copy), t21 (copy)
                            if p103.Name == "AC Server" then
                                selectToggle(p103, p47.server, t21)
                            elseif t19[p103.Name] then
                                selectToggle(p103, t19[p103.Name], t21)
                            end
                        end, nil, targetPlayer)

                        local timeDetails = {
                            maxSuggestions = 3,
                            suggestionPos = 1,
                            suggestionDisplayed = 0,
                            forceExecute = false,
                            currentBarCommand = nil,
                            specificArg = "player",
                            mainParent = MainFrame2.Parent,
                            textBox = TextBox,
                            rframe = SearchFrame.ResultsFrame,
                            highlightColor = Color3.fromRGB(50, 50, 50),
                            otherColor = Color3.fromRGB(80, 80, 80),
                            suggestionLabels = {}
                        }

                        HDAdminMain:GetModule("CmdBar"):SetupTextbox(p46, timeDetails)
                        timeDetails = p47.message

                        if timeDetails and timeDetails ~= "" and timeDetails ~= " " then
                            TextBox3.Text = timeDetails
                        end

                        TextBox2.Text = "Alert from " .. HDAdminMain.player.Name

                        local FinalResult = v42.FinalResult
                        local Example = FinalResult.Frame.Example

                        setupFinalResult(v42, v145, v144, function() -- line: 1462
                            -- upvalues: t20 (copy), TextBox (copy), TextBox2 (copy), TextBox3 (copy), HDAdminMain (copy)
                            local Text = TextBox2.Text
                            local Text2 = TextBox3.Text
                            local v148 = t20["AC Server"]
                            local v149 = TextBox.Text:gsub(" ", function(_) -- line: 1466
                                return ""
                            end)

                            return (HDAdminMain.signals.RetrieveAlertData:InvokeServer({
                                Title = Text,
                                Message = Text2,
                                Server = v148,
                                PlayerArg = v149
                            }))
                        end, function(p105) -- line: 1477
                            -- upvalues: FinalResult (copy), Example (copy)
                            Example.Title.Text = p105.Title
                            Example.Message.Text = p105.Message
                            FinalResult.Visible = true
                        end, function() -- line: 1482
                            -- upvalues: HDAdminMain (copy)
                            return HDAdminMain.signals.ExecuteAlert:InvokeServer()
                        end)
                    elseif v37 == 13 then
                        local TextBox = MainFrame2.LinkFrame.TextBox
                        local v150 = tostring(p47)
                        local v151 = "roblox.com/game-pass/" .. v150
                        local connection, connection2
                        local targetPlayer = MainFrame2.MessageFrame.ImageLabel
                        local Title = DragBar.Title

                        task.defer(function() -- line: 1497
                            -- upvalues: v150 (copy), Title (copy), HDAdminMain (copy)
                            local function v152() -- line: 1498
                                -- upvalues: v150 (copy), HDAdminMain (copy)
                                return HDAdminMain.marketplaceService:GetProductInfo(v150, Enum.InfoType.GamePass).Name
                            end

                            local _, result = pcall(v152)

                            Title.Text = ("Unlock %*"):format(result)
                        end)
                        TextBox.PlaceholderText = v151
                        TextBox.Text = v151
                        targetPlayer.Image = ("rbxthumb://type=GamePass&id=%*&w=150&h=150"):format(v150)
                        connection = v42:GetPropertyChangedSignal("Visible"):Connect(function() -- line: 1506
                            -- upvalues: v42 (ref), connection (ref), connection2 (ref)
                            if v42.Visible then
                                return
                            end

                            connection:Disconnect()
                            connection2:Disconnect()
                        end)
                        connection2 = TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- line: 1512
                            -- upvalues: TextBox (copy), v151 (copy)
                            TextBox.Text = v151
                        end)
                    elseif v37 == 14 then
                        v42.ClickAway.MouseButton1Click:Once(function() -- line: 1523
                            -- upvalues: v42 (ref), t1 (copy)
                            t1:DestroyCommandMenuFrame(v42)
                        end)
                    elseif v37 == 15 then
                        v42.ClickAway.MouseButton1Click:Once(function() -- line: 1531
                            -- upvalues: v42 (ref), t1 (copy)
                            t1:DestroyCommandMenuFrame(v42)
                        end)
                    elseif v37 == 16 then
                        local v155 = v42.ZIndex + 10
                        local v156 = v42

                        v156.ZIndex = v155
                        v156.Position = HDAdminMain.gui.MainFrame.Position
                        v156:SetAttribute("AlsoDragMainFrame", true)

                        local v157

                        v155 = nil

                        for _, v158 in HDAdminMain.commandInfo do
                            if v158 and v158.Name == "emote" then
                                v157 = v158
                                v155 = v158
                                break
                            end
                        end

                        if not v155 then
                            return
                        end

                        local ScrollFrame = v42.MainFrame.ScrollFrame
                        local SearchFrame = HDAdminMain:GetModule("cf"):GetEmotes()
                        local _ = HDAdminMain.gui.MainFrame.Pages
                        local CommandTemplate = HDAdminMain:GetModule("PageCommands"):GetCommandTemplate()
                        local v159
                        local SearchFrame2 = HDAdminMain.pdata.Prefix or ";"
                        local clone = CommandTemplate:Clone()

                        clone.BackgroundColor3 = Color3.fromRGB(95, 95, 95)
                        clone.TextLabel.Position = UDim2.new(0.04, 0, 0.5, 0)
                        clone.Arrow:Destroy()
                        clone.LayoutOrder = -1
                        clone.TextLabel.Text = ("Type %*emotes to view"):format(SearchFrame2)
                        clone.Name = "TopLabel"
                        clone.Visible = true
                        clone.Parent = ScrollFrame

                        local t22 = {}
                        local t23 = {}
                        local t24 = {}

                        local function createLabel(p106) -- line: 1579
                            -- upvalues: v157 (ref), ScrollFrame (copy), CommandTemplate (copy), v159 (ref), t22 (copy), t23 (copy), t24 (copy), t1 (copy), HDAdminMain (copy)
                            local id = p106.id
                            local v160 = tostring(id)
                            local name = p106.name
                            local clone = CommandTemplate:Clone()

                            table.insert(t24, v160)
                            clone.LayoutOrder = #t24
                            t22[v160] = clone
                            t23[v160] = p106
                            t1:SetupUnlockUGC(id, clone.UnlockUGC)
                            t1:SetupFavoriteUGC(id, clone.FavoriteUGC)
                            clone.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                            clone.RunCommand.Visible = true
                            clone.RunIcon.Visible = true
                            clone.PendingIcon.Visible = true
                            clone.Expand.Visible = false
                            clone.Arrow.Visible = false

                            local PageCommands = HDAdminMain:GetModule("PageCommands")
                            local v161 = v157

                            PageCommands:SetupUICommandRunner(clone, v161, " me " .. name)
                            clone.TextLabel.Text = name
                            clone.Name = name
                            clone.Visible = true
                            clone.Parent = ScrollFrame
                            v159 = clone
                        end

                        local function updateOrder() -- line: 1603
                            -- upvalues: ScrollFrame (copy), v159 (ref), clone (copy), t22 (copy), t24 (copy), HDAdminMain (copy)
                            local v162 = HDAdminMain.pdata.FavoritedUGC or {}

                            table.sort(t24, function(p107, p108) -- line: 1605
                                -- upvalues: v162 (copy), t22 (copy)
                                local v163 = v162[p107]
                                local v164 = v162[p108]

                                if v163 and v164 then
                                    return (v163.addedTime or 0) > (v164.addedTime or 0)
                                end

                                if v163 or v164 then
                                    return v163 and not v164
                                end

                                local v165 = t22[p107]
                                local v166 = t22[p108]

                                return v165.LayoutOrder < v166.LayoutOrder
                            end)

                            local n4 = 0

                            for _, v167 in t24 do
                                local v168 = t22[v167]

                                n4 += 1
                                v168.LayoutOrder = n4
                                v168.BackgroundColor3 = HDAdminMain:GetModule("cf"):GetLabelBackgroundColor(n4)
                                v159 = v168
                            end

                            local v169 = v159

                            ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, v169.AbsolutePosition.Y - clone.AbsolutePosition.Y + v169.AbsoluteSize.Y)
                        end

                        for v170, v171 in SearchFrame do
                            createLabel(v171, v170)
                        end

                        updateOrder()

                        local connection = v1:Connect(function(p109, p110) -- line: 1636
                            -- upvalues: t22 (copy), createLabel (copy), updateOrder (copy), t1 (copy)
                            if p110 and not t22[tostring(p109)] then
                                local NameFromEmoteId = t1:GetNameFromEmoteId(p109)

                                createLabel({
                                    id = tonumber(p109),
                                    name = NameFromEmoteId
                                })
                            end

                            task.defer(updateOrder)
                        end)

                        v42.Destroying:Once(function() -- line: 1647
                            -- upvalues: connection (copy)
                            connection:Disconnect()
                        end)
                        task.delay(0.1, function() -- line: 1652
                            -- upvalues: ScrollFrame (copy), v159 (ref), clone (copy)
                            local v172 = v159

                            ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, v172.AbsolutePosition.Y - clone.AbsolutePosition.Y + v172.AbsoluteSize.Y)
                        end)
                    elseif v37 == 18 then
                        v42.ClickAway.MouseButton1Click:Once(function() -- line: 1660
                            -- upvalues: v42 (ref), t1 (copy)
                            t1:DestroyCommandMenuFrame(v42)
                        end)

                        local v174 = MainFrame2.Unlock
                        local v175 = p47[1]
                        local v176 = false

                        v174.MouseButton1Click:Connect(function() -- line: 1666
                            -- upvalues: v175 (copy), v176 (ref), HDAdminMain (copy)
                            if v176 then
                                return
                            end

                            v176 = true
                            HDAdminMain.signals.PurchaseAccessory:FireServer(v175)
                            task.delay(1, function() -- line: 1670
                                -- upvalues: v176 (ref)
                                v176 = false
                            end)
                        end)

                        local Pages = t1:GetNameFromEmoteId(v175)
                        local SearchFrame = HDAdminMain:GetModule("cf"):GetAnimationId(v175)
                        local SearchFrame2 = HDAdminMain:GetModule("cf"):denormalizeName(Pages)

                        v174 = MainFrame2.ViewportFrame
                        MainFrame2.Title.Text = SearchFrame2
                        t1:SetupAnimatedRig(v174, SearchFrame)
                    end
                else
                    local v177

                    if HDAdminMain.device ~= "Mobile" then
                        v177 = UDim2.new(0, 40, 1, -145)

                        local v178 = v42

                        v178.Position = v177
                        v178.Size = UDim2.new(0, 315, 0, 105)
                    end

                    v177 = MainFrame2.PlayerFrame.SearchFrame
                    v77 = v177.TextBox
                    v77.Text = p47 and p47.TargetName or HDAdminMain.player.Name

                    local Send = {
                        maxSuggestions = 3,
                        suggestionPos = 1,
                        suggestionDisplayed = 0,
                        forceExecute = false,
                        currentBarCommand = nil,
                        specificArg = "player",
                        mainParent = MainFrame2.Parent,
                        textBox = v77,
                        rframe = v177.ResultsFrame,
                        highlightColor = Color3.fromRGB(50, 50, 50),
                        otherColor = Color3.fromRGB(80, 80, 80),
                        suggestionLabels = {}
                    }

                    HDAdminMain:GetModule("CmdBar"):SetupTextbox(p46, Send)
                    Send = MainFrame2:FindFirstChild("MessageFrame")

                    if Send then
                        Send.Visible = false
                    end
                end
            else
                local v179

                if HDAdminMain.device ~= "Mobile" then
                    v179 = UDim2.new(0, 35, 1, -105)

                    local v180 = v42

                    v180.Position = v179
                    v180.Size = UDim2.new(0, 315, 0, 70)
                end

                v179 = MainFrame2.SearchFrame

                local TextBox = v179.TextBox
                local t26 = {
                    maxSuggestions = 3,
                    suggestionPos = 1,
                    suggestionDisplayed = 0,
                    forceExecute = false,
                    currentBarCommand = nil,
                    mainParent = MainFrame2.Parent,
                    textBox = TextBox,
                    rframe = v179.ResultsFrame,
                    highlightColor = Color3.fromRGB(50, 50, 50),
                    otherColor = Color3.fromRGB(80, 80, 80),
                    suggestionLabels = {}
                }

                HDAdminMain:GetModule("CmdBar"):SetupTextbox(p46, t26)

                local Loading = MainFrame2.Loading

                MainFrame2.Execute.MouseButton1Down:Connect(function() -- line: 757
                    -- upvalues: TextBox (copy), Loading (copy), HDAdminMain (copy)
                    Loading.Visible = true

                    if #TextBox.Text > 1 then
                        local Text = TextBox.Text
                        local v181 = string.sub(Text, 1, 1)

                        if v181 ~= HDAdminMain.settings.UniversalPrefix and v181 ~= HDAdminMain.settings.ChatPrefix and v181 ~= HDAdminMain.pdata.Prefix then
                            Text = HDAdminMain.pdata.Prefix .. Text
                        end

                        if string.sub(Text, -1) == " " then
                            Text = string.sub(Text, 1, -1)
                        end

                        HDAdminMain.signals.RequestCommandSilent:InvokeServer(Text)
                    end

                    Loading.Visible = false
                end)
            end
        else
            local v182 = p47[2]
            local v183 = p46 == "dance"
            local InfoFrame = MainFrame2:FindFirstChild("InfoFrame")

            if InfoFrame then
                InfoFrame.Visible = false
            end

            local SearchFrame = MainFrame2:FindFirstChild("Desc")

            if SearchFrame then
                SearchFrame.Visible = false
            end

            MainFrame2.InputFrame.Visible = false

            local SearchFrame2 = p47[1]

            if SearchFrame2 ~= "Info" or not SearchFrame then
                if SearchFrame2 == "Input" then
                    local TextBox = MainFrame2.InputFrame.Frame.TextBox
                    local v184 = HDAdminMain.commandSpeeds[p46]

                    MainFrame2.InputFrame.InputName.Text = v182 .. ":"
                    TextBox.Text = v184

                    local Character = HDAdminMain.player.Character

                    if v183 and Character then
                        task.delay(0.2, function() -- line: 578
                            -- upvalues: v42 (ref), TextBox (copy), Character (copy), t1 (copy)
                            local function listenForAnimation() -- line: 579
                                -- upvalues: listenForAnimation (copy), v42 (ref), TextBox (copy), Character (copy), t1 (copy)
                                local child

                                for _, child2 in pairs(Character:GetChildren()) do
                                    if child2:GetAttribute("HDDance") then
                                        child = child2
                                        break
                                    end
                                end

                                if child then
                                    local HDSpeed = child:GetAttribute("HDSpeed")

                                    if HDSpeed then
                                        TextBox.Text = HDSpeed
                                    end

                                    child.Destroying:Once(function() -- line: 592
                                        -- upvalues: listenForAnimation (copy), v42 (ref), t1 (copy)
                                        task.delay(0.2, function() -- line: 593
                                            -- upvalues: listenForAnimation (copy), v42 (ref), t1 (copy)
                                            if not listenForAnimation() then
                                                t1:DestroyCommandMenuFrame(v42)
                                            end
                                        end)
                                    end)
                                end

                                return child
                            end

                            listenForAnimation()
                        end)
                    end

                    if HDAdminMain.infoFramesViewed[v182] and InfoFrame then
                        HDAdminMain.infoFramesViewed[v182] = nil

                        local t27

                        if v182 == "Speed" then
                            t27 = {}

                            if HDAdminMain.device == "Computer" then
                                t27 = {
                                    { "Movement", "WASD" },
                                    { "Toggle flight", "E" },
                                    { "Up & Down", "R & F" }
                                }
                            else
                                t27 = {
                                    { "Movement", "Thumbstick" },
                                    { "Toggle flight", "Double-jump" }
                                }
                            end

                            for i = 1, 3 do
                                local v186 = InfoFrame["Info" .. i]
                                local v187 = t27[i]

                                if v187 then
                                    v186.Text = v187[1] .. ":"
                                    v186.TextLabel.Text = v187[2]
                                    v186.Visible = true
                                else
                                    v186.Visible = false
                                end
                            end

                            if not v183 then
                                InfoFrame.Okay.MouseButton1Down:Connect(function() -- line: 636
                                    -- upvalues: InfoFrame (copy)
                                    InfoFrame.Visible = false
                                end)
                                InfoFrame.Visible = true
                            end
                        end
                    end

                    local Text = TextBox.Text

                    TextBox.FocusLost:Connect(function() -- line: 644
                        -- upvalues: p46 (copy), TextBox (copy), v184 (copy), Text (ref), v183 (copy), HDAdminMain (copy)
                        local v188 = tonumber(TextBox.Text) or v184

                        TextBox.Text = "..."

                        local v189 = HDAdminMain.signals.RequestCommandModification:InvokeServer(HDAdminMain.pdata.Prefix .. p46 .. " me " .. v188)
                        local animations = HDAdminMain.settings.CommandLimits.animations

                        if v183 then
                            local Limit, Minimum = animations.Limit, animations.Minimum

                            if not (Limit < v188) then
                                Limit = if v188 < Minimum then Minimum else v188
                            end

                            TextBox.Text = Limit
                        elseif not v189 then
                            TextBox.Text = Text
                        end

                        Text = TextBox.Text
                    end)
                    MainFrame2.InputFrame.Visible = true
                end
            else
                MainFrame2.Desc.Text = p47[2]
                MainFrame2.Desc.Visible = true
            end

            local v190 = v42

            t1:UpdateCommandMenu(p46, v190)
            SearchFrame2 = MainFrame2:FindFirstChild("ChangeStatus")

            local v191 = SearchFrame2 and SearchFrame2.TextLabel

            MainFrame2.ChangeStatus.MouseButton1Down:Connect(function() -- line: 673
                -- upvalues: p46 (copy), v42 (ref), MainFrame2 (copy), v191 (copy), v183 (copy), t1 (copy), HDAdminMain (copy)
                MainFrame2.Loading.Visible = true

                if HDAdminMain.commandsToDisableCompletely[p46] then
                    local v192 = v191 and v191.Text or "DISABLE"
                    local v193 = if v192 == "DISABLE" or v192 == "STOP" then "!Un" .. p46 else "!" .. p46

                    HDAdminMain.signals.RequestCommandModification:InvokeServer(v193)

                    if v183 then
                        task.defer(function() -- line: 685
                            -- upvalues: v42 (ref), t1 (copy)
                            t1:DestroyCommandMenuFrame(v42)
                        end)
                    end

                    wait(1)
                elseif HDAdminMain.commandsActive[p46] then
                    HDAdminMain.commandsActive[p46] = nil
                else
                    HDAdminMain:GetModule("cf"):ActivateClientCommand(p46)
                    wait(0.5)
                end

                t1:UpdateCommandMenu(p46, v42)

                if v42 and v42.Parent then
                    MainFrame2.Loading.Visible = false
                end
            end)
            v190.ZIndex = v42.ZIndex + 11

            local GetFrame = MainFrame2:FindFirstChild("GetFrame")

            if v183 and GetFrame then
                local TextBox = GetFrame.LinkUGC.Holder.TextBox
                local HDPrevDance, v196, v197

                local function updateEmoteId() -- line: 708
                    -- upvalues: v42 (ref), GetFrame (copy), TextBox (copy), HDPrevDance (ref), v196 (ref), v197 (ref), t1 (copy), HDAdminMain (copy)
                    if v42.Parent then
                        HDPrevDance = HDAdminMain.player:GetAttribute("HDPrevDance")
                        TextBox.Text = ("roblox.com/catalog/%*"):format(HDPrevDance)

                        if v196 then
                            v196:Disconnect()
                        end

                        if v197 then
                            v197:Disconnect()
                        end

                        v196 = t1:SetupUnlockUGC(HDPrevDance, GetFrame.UnlockUGC)
                        v197 = t1:SetupFavoriteUGC(HDPrevDance, GetFrame.FavoriteUGC)
                    end
                end

                updateEmoteId()
                task.delay(0.25, updateEmoteId)
                task.delay(0.5, updateEmoteId)
                task.delay(1, updateEmoteId)
                DragBar.Title.Text = "Emote"
                TextBox.TextSize = MainFrame2.InputFrame.Frame.TextBox.AbsoluteSize.Y
            end
        end

        setupOriginalZIndex(v42, p49)
        table.insert(HDAdminMain.commandMenus, v42)
        updateZIndex(HDAdminMain.commandMenus)
    end

    local gui = HDAdminMain.gui

    v42.Parent = gui
    v42.Visible = true
end

function t1.RegisterEmoteId(_, p112) -- line: 1692
    -- upvalues: v1 (copy)
    v1:Fire(p112, true)
end

function t1.GetNameFromEmoteId(_, p114) -- line: 1696
    -- upvalues: HDAdminMain (copy)
    local Emotes = HDAdminMain:GetModule("cf"):GetEmotes()
    local v199 = tonumber(p114)

    for _, v200 in Emotes do
        if tonumber(v200.id) == v199 then
            return v200.name
        end
    end

    return "unknown"
end

local v201 = false

function t1.SetupFavoriteUGC(_, p116, p117) -- line: 1711
    -- upvalues: t1 (copy), HDAdminMain (copy), v1 (copy), v201 (ref)
    p117.Visible = true

    local v202 = tostring(p116)
    local AvatarEditorService = game:GetService("AvatarEditorService")
    local v203 = (HDAdminMain.pdata.FavoritedUGC or {})[v202] == nil

    local function updateStar(p118) -- line: 1717
        -- upvalues: p116 (copy), p117 (copy), v203 (ref), t1 (copy), HDAdminMain (copy), v1 (copy)
        local NameFromEmoteId = t1:GetNameFromEmoteId(p116)
        local v204 = ("Removed '%*' %* from favorites"):format(NameFromEmoteId, p116)
        local v205 = not v203
        local n5 = 117947994309914

        if v205 then
            v204 = ("Added '%*' %* to favorites"):format(NameFromEmoteId, p116)
            n5 = 101602995984924
        end

        if p117.Parent then
            p117.ImageLabel.Image = "rbxassetid://" .. n5
        end

        if p118 then
            v1:Fire(p116, v205)
            HDAdminMain:GetModule("Notices"):Notice("Notice", HDAdminMain.hdAdminCoreName, v204, {
                "CallFunctionWithTime",
                3
            })
        end
    end

    local connection = v1:Connect(function(p119, p120) -- line: 1734
        -- upvalues: p116 (copy), v203 (ref), updateStar (copy)
        if p119 == p116 then
            v203 = not p120
            updateStar()
        end
    end)

    p117.Destroying:Once(function() -- line: 1740
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)
    updateStar()

    local function registerServer(p121, p122, p123) -- line: 1744
        -- upvalues: v202 (copy), HDAdminMain (copy), v201 (ref)
        local function v206() -- line: 1745
            -- upvalues: p121 (copy), p122 (copy), p123 (copy), HDAdminMain (copy)
            return HDAdminMain.signals.FavoriteUGC:InvokeServer({ p121, p122, p123 })
        end

        local v207, v208, v209 = pcall(v206)

        if not v207 then
            v208, v209 = false, v208
        end

        if not v208 then
            HDAdminMain:GetModule("Notices"):Notice("Error", HDAdminMain.hdAdminCoreName, (tostring(v209)))
            v201 = false
        end

        if v207 and v208 and p123 then
            local FavoritedUGC = HDAdminMain.pdata.FavoritedUGC

            if typeof(v209) == "table" then
                FavoritedUGC[v202] = v209
            end
        end

        return v208, v209
    end

    return p117.MouseButton1Click:Connect(function() -- line: 1764
        -- upvalues: p116 (copy), AvatarEditorService (copy), v203 (ref), updateStar (copy), registerServer (copy), v201 (ref)
        if v201 then
            return
        end

        local connection = AvatarEditorService.PromptSetFavoriteCompleted:Once(function(p124) -- line: 1768
            -- upvalues: p116 (copy), v203 (ref), updateStar (copy), registerServer (copy), v201 (ref)
            if p124 ~= Enum.AvatarPromptResult.PermissionDenied then
                local v210 = v203

                v203 = not v203
                registerServer(p116, v210, true)
                updateStar(true)
            end

            v201 = false
        end)

        v201 = true

        if registerServer(p116, v203, false) then
            AvatarEditorService:PromptSetFavorite(p116, Enum.AvatarItemType.Asset, v203)
        else
            connection:Disconnect()
        end
    end)
end

function t1.SetupUnlockUGC(_, p126, p127) -- line: 1789
    -- upvalues: HDAdminMain (copy)
    local v212 = false

    p127.Visible = true

    return p127.MouseButton1Click:Connect(function() -- line: 1792
        -- upvalues: p126 (copy), v212 (ref), HDAdminMain (copy)
        if v212 then
            return
        end

        v212 = true
        task.delay(1, function() -- line: 1795
            -- upvalues: v212 (ref)
            v212 = false
        end)
        HDAdminMain:GetModule("cf"):CreateNewCommandMenu("Unlock", {
            p126
        }, 18, true)
    end)
end

function t1.GetMousePoint(_, _) -- line: 1803
    -- upvalues: HDAdminMain (copy)
    local v213 = HDAdminMain.camera:ScreenPointToRay(HDAdminMain.lastHitPosition.X, HDAdminMain.lastHitPosition.Y)
    local v214 = Ray.new(v213.Origin, v213.Direction * 100)
    local v215, v216 = workspace:FindPartOnRay(v214, HDAdminMain.player.Character)

    return v215, v216
end

function t1.GetLabelBackgroundColor(_, p131) -- line: 1810
    if p131 % 2 == 0 then
        return (Color3.fromRGB(50, 50, 50))
    end

    return (Color3.fromRGB(40, 40, 40))
end

function t1.GenerateTagFromId(_, p133) -- line: 1818
    -- upvalues: HDAdminMain (copy)
    local alphabet = HDAdminMain.alphabet
    local v217 = #alphabet
    local v219 = math.ceil(p133 / #alphabet)
    local v221 = math.ceil(p133 / (#alphabet) ^ 2)
    local v222 = alphabet[p133 % v217] or alphabet[v217]
    local v223 = alphabet[v219 % v217] or alphabet[v217]

    return (alphabet[v221 % v217] or alphabet[v217]) .. v223 .. v222
end

function t1.ClearPage(_, p135) -- line: 1829
    for _, child in pairs(p135:GetChildren()) do
        if child.Name == "UIListLayout" or string.sub(child.Name, 1, 8) == "Template" then
            if child:IsA("Frame") then
                child.Visible = false
            end
        else
            child:Destroy()
        end
    end
end

function t1.UpdateClientData(_) -- line: 1839
    -- upvalues: HDAdminMain (copy)
    HDAdminMain.pdata = HDAdminMain.rfunction:InvokeServer("RetrievePlayerData")
end

function t1.SetupAnimatedRig(_, p138, p139) -- line: 1843
    -- upvalues: HDAdminMain (copy)
    local ViewportCamera = p138:FindFirstChild("ViewportCamera")

    if not ViewportCamera then
        ViewportCamera = Instance.new("Camera")
        ViewportCamera.Name = "ViewportCamera"
        ViewportCamera.Parent = p138
        p138.CurrentCamera = ViewportCamera
    end

    local ViewportWorldModel = p138.ViewportWorldModel
    local clone = HDAdminMain.client.Assets.BlockyR15:Clone()
    local Humanoid, HumanoidRootPart = clone.Humanoid, clone.HumanoidRootPart
    local v224 = CFrame.Angles(0, 3.141592653589793, 0)
    local v225 = CFrame.new(0, -0.4, 15.75)

    ViewportCamera.FieldOfView = 20
    ViewportCamera.CFrame = HumanoidRootPart.CFrame * v224 * v225
    clone.Parent = ViewportWorldModel
    task.defer(function() -- line: 1860
        -- upvalues: clone (copy), HDAdminMain (copy)
        local function v226() -- line: 1861
            -- upvalues: clone (copy), HDAdminMain (copy)
            clone.Humanoid:ApplyDescription(HDAdminMain.player.Character.Humanoid:GetAppliedDescription(), Enum.AssetTypeVerification.Always)
        end

        pcall(v226)
    end)

    local Animation = Instance.new("Animation")

    Animation.AnimationId = "rbxassetid://" .. p139
    Animation.Parent = p138

    local result
    local ok = true

    local function trackCallback(p140) -- line: 1872
        -- upvalues: result (ref), ok (ref)
        task.spawn(function() -- line: 1873
            -- upvalues: p140 (copy), result (ref), ok (ref)
            while not result and ok == true do
                task.wait()
            end

            if ok then
                p140(result)
            end
        end)
    end

    task.defer(function() -- line: 1883
        -- upvalues: Humanoid (copy), Animation (copy), result (ref), ok (ref)
        local function v227() -- line: 1886
            -- upvalues: Humanoid (copy), Animation (copy)
            return Humanoid.Animator:LoadAnimation(Animation)
        end

        ok, result = pcall(v227)

        if not ok then
            return
        end

        result.Looped = true
        result:Play()
    end)

    return clone, trackCallback
end

return t1
