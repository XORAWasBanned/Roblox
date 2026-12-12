-- Path: ReplicatedStorage.HDAdminHDClient.Modules.GUIs
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local v1 = HDAdminMain:GetModule("Signal").new()
local v2
local t2 = {
    About = { "Soon" },
    Revenue = { "Soon" },
    Commands = { "Commands" },
    Boost = { "Buy" },
    Moderation = { "Ranks", "Server Ranks", "Banland" },
    Settings = { "Custom" }
}
local MainFrame = HDAdminMain.gui.MainFrame
local DragBar = MainFrame.DragBar
local _ = HDAdminMain.gui.CustomTopBar.ImageButton
local Pages = MainFrame.Pages
local v3 = Pages.Home
local v4 = true
local BindableEvent = Instance.new("BindableEvent")

local function displayHomeArrowIcons(p1) -- line: 32
    -- upvalues: MainFrame (copy)
    for _, child in pairs(MainFrame.Pages.Home:GetChildren()) do
        if child:FindFirstChild("Arrow") then
            child.Arrow.Visible = p1
        end
    end
end

local function updateDragBar(p2, p3) -- line: 40
    -- upvalues: DragBar (copy), v3 (ref), displayHomeArrowIcons (copy)
    p2 = p2 or v3

    local v6 = if p3 == nil then v3:GetAttribute("HideBack") else p3
    local v7 = p2.Name == "Home"
    local v8 = UDim2.new(0.04, 0, 0.15, 0)

    if v7 then
        DragBar.Left.Title.Text = "Dashboard"
        DragBar.Left.Back.Visible = false
        DragBar.Left.Gap2.Visible = false
        DragBar.Left.Nanoblox.Visible = true
        DragBar.Left.Title.Position = v8
        displayHomeArrowIcons(true)
    else
        if v6 then
            DragBar.Left.Back.Visible = false
            DragBar.Left.Title.Position = v8
            DragBar.Left.Gap2.Visible = true
        else
            DragBar.Left.Back.Visible = true
            DragBar.Left.Title.Position = UDim2.new(0.15, 0, 0.15, 0)
            DragBar.Left.Gap2.Visible = false
        end

        local Name = p2.Name

        if Name == "Boost" then
            Name = "Unlock"
        end

        DragBar.Left.Nanoblox.Visible = false
        DragBar.Left.Title.Text = Name
        displayHomeArrowIcons(false)
    end
end

local function updateSearchbar(p4, p5) -- line: 73
    local SearchBar = p4:FindFirstChild("SearchBar")

    if not SearchBar then
        return
    end

    local v9 = if p5 == nil then SearchBar.Visible else p5

    if SearchBar.Visible ~= v9 then
        SearchBar.Visible = v9
    end

    local v10 = if v9 then 0.92 else 1

    for _, child in pairs(p4:GetChildren()) do
        if child:IsA("ScrollingFrame") then
            child.Size = UDim2.new(1, 0, v10, 0)
        end
    end
end

local function tweenPages(p6, p7, p8) -- line: 92
    -- upvalues: HDAdminMain (copy), v1 (copy), v2 (ref), v3 (ref), updateDragBar (copy), updateSearchbar (copy)
    local v11 = if p8 then 0 else 0.3
    local v12 = TweenInfo.new(v11, Enum.EasingStyle.Quad)
    local v13 = v3
    local v14 = HDAdminMain.tweenService:Create(v3, v12, {
        Position = p6
    })
    local v15 = HDAdminMain.tweenService:Create(p7, v12, {
        Position = UDim2.new(0, 0, 0, 0)
    })

    if p7.Name == "Home" then
        p7.Position = UDim2.new(-1, 0, 0, 0)
    else
        p7.Position = UDim2.new(1, 0, 0, 0)

        if p7.Name == "Moderation" then
            spawn(function() -- line: 108
                -- upvalues: HDAdminMain (copy)
                HDAdminMain:GetModule("PageModeration"):UpdatePages()
            end)
        end
    end

    if v13.Name == "Home" and not p8 then
        updateSearchbar(p7, true)
    end

    p7.Visible = true
    v14:Play()
    v15:Play()
    v3 = p7
    v2 = p7.Name
    v1:Fire(p7.Name)
    updateDragBar()
    v15.Completed:Wait()
    v13.Visible = false
end

MainFrame.Visible = false

for _, child in pairs(Pages.Home:GetChildren()) do
    if child:IsA("TextButton") then
        local Fade = child.Fade

        local function pressButton() -- line: 134
            -- upvalues: Pages (copy), v4 (ref), tweenPages (copy), child (copy)
            if not v4 then
                return
            end

            v4 = false

            local v16 = Pages:FindFirstChild(child.Name)

            if v16 then
                tweenPages(UDim2.new(-1, 0, 0, 0), v16)
            end

            v4 = true
        end

        local RankBlocker = child:FindFirstChild("RankBlocker")

        child.MouseButton1Click:Connect(function() -- line: 145
            -- upvalues: Pages (copy), v4 (ref), tweenPages (copy), child (copy), RankBlocker (copy)
            if RankBlocker and RankBlocker.Visible or not v4 then
                return
            end

            v4 = false

            local v17 = Pages:FindFirstChild(child.Name)

            if v17 then
                tweenPages(UDim2.new(-1, 0, 0, 0), v17)
            end

            v4 = true
        end)
        child.InputBegan:Connect(function(_) -- line: 151
            -- upvalues: HDAdminMain (copy), Fade (copy)
            HDAdminMain.tweenService:Create(Fade, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.95
            }):Play()
        end)
        child.InputEnded:Connect(function(p10) -- line: 154
            -- upvalues: HDAdminMain (copy), Fade (copy)
            if p10.UserInputType ~= Enum.UserInputType.Keyboard then
                HDAdminMain.tweenService:Create(Fade, TweenInfo.new(0.2), {
                    BackgroundTransparency = 1
                }):Play()
            end
        end)
    end
end

local function navigateNewPage(p11, p12, p13, p14, p15) -- line: 164
    -- upvalues: HDAdminMain (copy), t2 (copy), updateSearchbar (copy)
    local v18 = if p15 then 0 else 0.3
    local v19 = TweenInfo.new(v18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v20 = t2[p11.Name]
    local v21, v22

    if tonumber(p12) then
        local v23 = v20[p12]

        v22 = v23 and p11[v23]
        v21 = v22
    end

    local v25 = v20[p13]
    local v26 = v25 and p11[v25]

    if not v26 then
        return
    end

    if v22 and v22:IsA("ScrollingFrame") then
        v22.ScrollBarImageTransparency = 1
    end

    if v26:IsA("ScrollingFrame") then
        v26.ScrollBarImageTransparency = 0
    end

    updateSearchbar(p11)

    for _, v27 in pairs(v20) do
        local v28 = p11[v27]

        if v28 ~= v26 and v28 ~= v22 then
            v28.Position = UDim2.new(-2, 0, v28.Position.Y.Scale, 0)
        end
    end

    local v29 = if p14 == "Right" then 1 elseif p14 == "Left" then -1 else nil
    local v30 = v29 * -1

    if p11:FindFirstChild("NavigateButtons") then
        p11.NavigateButtons.TextLabel.Text = v26.Name
    end

    v26.Position = UDim2.new(v29, 0, v26.Position.Y.Scale, v26.Position.Y.Offset)
    HDAdminMain.tweenService:Create(v26, v19, {
        Position = UDim2.new(0, 0, v26.Position.Y.Scale, 0)
    }):Play()

    if not v22 then
        return
    end

    local v31 = HDAdminMain.tweenService:Create(v22, v19, {
        Position = UDim2.new(v30, 0, v22.Position.Y.Scale, 0)
    })

    v31:Play()
    spawn(function() -- line: 215
        -- upvalues: v21 (ref), v30 (copy), v31 (copy)
        v31.Completed:Wait()

        if v21.Position.X.Scale == v30 then
            v21.Position = UDim2.new(-2, 0, v21.Position.Y.Scale, 0)
        end
    end)
end

for _, child in pairs(Pages:GetChildren()) do
    if child:FindFirstChild("NavigateButtons") then
        local n1 = 1
        local v33 = t2[child.Name]
        local n2 = 0

        for v34, v35 in pairs(v33) do
            local v36 = child[v35]

            if v34 == 1 then
                child.NavigateButtons.TextLabel.Text = v35
            else
                n2 = 1
            end

            v36.Position = UDim2.new(n2, 0, v36.Position.Y.Scale, 0)
            v36.Visible = true
        end

        for _, child2 in pairs(child.NavigateButtons:GetChildren()) do
            if child2:IsA("TextButton") then
                child2.MouseButton1Down:Connect(function() -- line: 240
                    -- upvalues: navigateNewPage (copy), child (copy), n1 (ref), v33 (copy), child2 (copy)
                    local v37 = n1

                    if child2.Name == "Right" then
                        n1 += 1

                        if n1 > #v33 then
                            n1 = 1
                        end
                    elseif child2.Name == "Left" then
                        n1 -= 1

                        if n1 < 1 then
                            n1 = #v33
                        end
                    end

                    navigateNewPage(child, v37, n1, child2.Name)
                end)
            end
        end
    end
end

local Left, Right = DragBar.Left, DragBar.Right

local function applyCallback(p16, p17) -- line: 262
    -- upvalues: v4 (ref)
    p16.MouseButton1Down:Connect(function(...) -- line: 263
        -- upvalues: p16 (copy), p17 (copy), v4 (ref)
        if not v4 then
            return
        end

        v4 = false
        p17(p16)
        v4 = true
    end)
end

local Back = Left.Back

local function v39() -- line: 271
    -- upvalues: Pages (copy), tweenPages (copy)
    tweenPages(UDim2.new(1, 0, 0, 0), Pages.Home)
end

Back.MouseButton1Down:Connect(function(...) -- line: 263
    -- upvalues: v4 (ref), Back (copy), v39 (copy)
    if not v4 then
        return
    end

    v4 = false
    v39(Back)
    v4 = true
end)

local Minimise = Right.Minimise

local function v40(p18) -- line: 274
    -- upvalues: HDAdminMain (copy), Pages (copy)
    if p18.TextLabel.Text == "-" then
        HDAdminMain.tweenService:Create(Pages, TweenInfo.new(0.5), {
            Position = UDim2.new(0, 0, -0.79, 0)
        }):Play()
        p18.TextLabel.Text = "+"
    else
        Pages.Parent.Visible = true
        HDAdminMain.tweenService:Create(Pages, TweenInfo.new(0.5), {
            Position = UDim2.new(0, 0, 0.1, 0)
        }):Play()
        p18.TextLabel.Text = "-"
    end
end

Minimise.MouseButton1Down:Connect(function(...) -- line: 263
    -- upvalues: v4 (ref), Minimise (copy), v40 (copy)
    if not v4 then
        return
    end

    v4 = false
    v40(Minimise)
    v4 = true
end)

local Close = Right.Close

local function v41() -- line: 284
    -- upvalues: t1 (copy)
    t1:CloseMainFrame()
end

Close.MouseButton1Down:Connect(function(...) -- line: 263
    -- upvalues: v4 (ref), Close (copy), v41 (copy)
    if not v4 then
        return
    end

    v4 = false
    v41(Close)
    v4 = true
end)

local CmdBar = HDAdminMain:GetModule("CmdBar")
local ToggleCmdbar = Right.ToggleCmdbar
local BackgroundTransparency = ToggleCmdbar.BackgroundTransparency

local function updateCmdbarToggle() -- line: 291
    -- upvalues: HDAdminMain (copy), v2 (ref), CmdBar (copy), ToggleCmdbar (copy), BackgroundTransparency (copy)
    if CmdBar.isOpen then
        ToggleCmdbar.BackgroundTransparency = 0.25
    else
        ToggleCmdbar.BackgroundTransparency = BackgroundTransparency
    end

    ToggleCmdbar.Visible = HDAdminMain.pdata.Rank > 0 and v2 == "Commands" and HDAdminMain.device == "Computer"
end

local function v43() -- line: 301
    -- upvalues: HDAdminMain (copy), v2 (ref), CmdBar (copy), ToggleCmdbar (copy), BackgroundTransparency (copy)
    if CmdBar.isOpen then
        ToggleCmdbar.BackgroundTransparency = 0.25
    else
        ToggleCmdbar.BackgroundTransparency = BackgroundTransparency
    end

    ToggleCmdbar.Visible = HDAdminMain.pdata.Rank > 0 and v2 == "Commands" and HDAdminMain.device == "Computer"

    if CmdBar.isOpen then
        CmdBar:CloseCmdBar()
    else
        CmdBar:OpenCmdBar()
    end

    if CmdBar.isOpen then
        ToggleCmdbar.BackgroundTransparency = 0.25
    else
        ToggleCmdbar.BackgroundTransparency = BackgroundTransparency
    end

    ToggleCmdbar.Visible = HDAdminMain.pdata.Rank > 0 and v2 == "Commands" and HDAdminMain.device == "Computer"
end

ToggleCmdbar.MouseButton1Down:Connect(function(...) -- line: 263
    -- upvalues: v4 (ref), ToggleCmdbar (copy), v43 (copy)
    if not v4 then
        return
    end

    v4 = false
    v43(ToggleCmdbar)
    v4 = true
end)
CmdBar.cmdbarToggled:Connect(updateCmdbarToggle)
task.defer(function() -- line: 311
    -- upvalues: HDAdminMain (copy), updateCmdbarToggle (copy)
    HDAdminMain:GetModule("cf"):GetRankChangedSignal():Connect(updateCmdbarToggle)
end)
v1:Connect(updateCmdbarToggle)

function t1.OpenMainFrame(_) -- line: 321
    -- upvalues: HDAdminMain (copy)
    local TopbarIcons = HDAdminMain:GetModule("TopbarIcons")
    local Dashboard, Commands = TopbarIcons.Dashboard, TopbarIcons.Commands

    if not (Commands.isEnabled and Commands.isSelected) then
        Dashboard:select()
    end
end

function t1.CloseMainFrame(_) -- line: 331
    -- upvalues: HDAdminMain (copy)
    local TopbarIcons = HDAdminMain:GetModule("TopbarIcons")

    TopbarIcons.Dashboard:deselect()
    TopbarIcons.Commands:deselect()
end

task.defer(function() -- line: 336
    -- upvalues: HDAdminMain (copy), BindableEvent (copy)
    local TopbarIcons = HDAdminMain:GetModule("TopbarIcons")

    TopbarIcons.Dashboard:bindEvent("deselected", function() -- line: 338
        -- upvalues: BindableEvent (copy)
        BindableEvent:Fire()
    end)
    TopbarIcons.Commands:bindEvent("deselected", function() -- line: 341
        -- upvalues: BindableEvent (copy)
        BindableEvent:Fire()
    end)
end)
t1:CloseMainFrame()
updateDragBar()

local t3 = {}

function t1.ShowSpecificPage(_, p22, p23, p24, p25, p26, p27) -- line: 350
    -- upvalues: t1 (copy), HDAdminMain (copy), v1 (copy), v2 (ref), t2 (copy), DragBar (copy), Pages (copy), v3 (ref), BindableEvent (copy), updateDragBar (copy), updateSearchbar (copy), tweenPages (copy), navigateNewPage (copy), t3 (copy)
    local v46 = p24
    local v47

    if p22 == "Boost" and p23 == "Buy" then
        local v48

        if p27 then
            v48 = false
        else
            if p24 ~= true then
                task.defer(function() -- line: 355
                    -- upvalues: HDAdminMain (copy)
                    local cf = HDAdminMain:GetModule("cf")

                    if not cf:HasBooster() then
                        cf:PromptGamepass(HDAdminMain.player, "Booster")
                    end
                end)
            end

            v48 = p24 ~= false
        end

        v47 = v48
        BindableEvent.Event:Once(function() -- line: 366
            -- upvalues: HDAdminMain (copy)
            HDAdminMain:GetModule("PageBooster"):OfferOnClose()
            HDAdminMain:GetModule("GUIs"):ShowSpecificPage("Commands")
        end)
    else
        v47 = false
    end

    if p24 then
        if typeof(p24) ~= "string" then
            v46 = nil
        end

        v47 = true
    end

    for _, child in pairs(Pages:GetChildren()) do
        if child.Name == p22 then
            if v47 then
                updateSearchbar(child, p26 == true)
                BindableEvent.Event:Once(function() -- line: 383
                    -- upvalues: child (copy), HDAdminMain (copy), updateSearchbar (copy)
                    local PageCommands = HDAdminMain:GetModule("PageCommands")

                    if PageCommands:GetSearchText() == "Booster" then
                        PageCommands:SetSearchText("")
                        HDAdminMain:GetModule("PageBooster"):OfferOnClose()
                    end

                    updateSearchbar(child, true)
                end)

                if v46 then
                    local BackOverride = DragBar.Left.Back.BackOverride
                    local connection

                    local function endConnection() -- line: 395
                        -- upvalues: BackOverride (copy), connection (ref)
                        if connection then
                            connection:Disconnect()
                            connection = nil
                            BackOverride.Visible = false
                        end
                    end

                    BackOverride.Visible = true
                    connection = BackOverride.MouseButton1Down:Connect(function() -- line: 404
                        -- upvalues: v46 (ref), p25 (copy), BackOverride (copy), connection (ref), t1 (copy), t3 (copy)
                        if connection then
                            connection:Disconnect()
                            connection = nil
                            BackOverride.Visible = false
                        end

                        local v50 = t3[v46] == true

                        t1:ShowSpecificPage(v46, p25, v50, nil, nil, true)
                    end)
                    BindableEvent.Event:Once(endConnection)
                    child:SetAttribute("HideBack", nil)
                else
                    child:SetAttribute("HideBack", true)
                    t3[p22] = true
                    BindableEvent.Event:Once(function() -- line: 414
                        -- upvalues: p22 (copy), child (copy), updateDragBar (copy), t3 (copy)
                        task.wait()
                        child:SetAttribute("HideBack", nil)
                        t3[p22] = nil
                        updateDragBar(child)
                    end)
                end

                updateDragBar(child)
            end

            if p22 == "Boost" and p23 == "Buy" then
                child:SetAttribute("HideBack", true)
            end

            if v3 == child then
                child.Visible = true
                updateDragBar(child)
            else
                tweenPages(UDim2.new(-1, 0, 0, 0), child, true)
            end

            local v52 = t2[child.Name]

            if v52 then
                local v53, v54

                for v55, v56 in pairs(v52) do
                    local v57 = child[v56]

                    if v57.Name == p23 then
                        v54 = v55
                    elseif v57.Position.X.Scale == 0 then
                        v53 = v55
                    end
                end

                if v53 == nil then
                    for i = 1, #v52 do
                        if i ~= v54 then
                            v53 = i
                        end
                    end
                end

                if p22 == "Moderation" and v3.Name == "Moderation" then
                    spawn(function() -- line: 454
                        -- upvalues: HDAdminMain (copy)
                        HDAdminMain:GetModule("PageModeration"):UpdatePages()
                    end)
                end

                if p23 ~= nil then
                    t1:OpenMainFrame()
                end

                if child:FindFirstChild("NavigateButtons") then
                    navigateNewPage(child, v53, v54, "Left", true)
                end
            end

            continue
        end

        child.Visible = false
    end

    v2 = p22
    v1:Fire(p22)
end

t1:ShowSpecificPage("Home")

local function showLoading(p28, p29) -- line: 476
    if p29 then
        p28.LoadingButton.Visible = true
        p28.MainButton.Visible = false
    else
        p28.LoadingButton.Visible = false
        p28.MainButton.Visible = true
    end
end

for _, child in pairs(HDAdminMain.warnings:GetChildren()) do
    child.CloseX.MouseButton1Down:Connect(function() -- line: 486
        -- upvalues: HDAdminMain (copy)
        HDAdminMain.warnings.Visible = false
    end)

    local MainButton = child:FindFirstChild("MainButton")

    if MainButton then
        local v58 = true

        MainButton.MouseButton1Down:Connect(function() -- line: 492
            -- upvalues: HDAdminMain (copy), child (copy), MainButton (copy), v58 (ref)
            if not v58 then
                return
            end

            v58 = false

            if child.Name == "BuyFrame" then
                local Value = MainButton.ProductId.Value

                if MainButton.ProductType.Value == "Gamepass" then
                    HDAdminMain:GetModule("cf"):PromptGamepass(HDAdminMain.player, Value)
                else
                    HDAdminMain.marketplaceService:PromptPurchase(HDAdminMain.player, Value)
                end
            elseif child.Name == "UnBan" then
                child.LoadingButton.Visible = true
                child.MainButton.Visible = false
                HDAdminMain.signals.RequestCommandModification:InvokeServer(HDAdminMain.pdata.Prefix .. "undirectban " .. child.PlrName.Text)
                HDAdminMain:GetModule("PageModeration"):CreateBanland()
                child.LoadingButton.Visible = false
                child.MainButton.Visible = true
                HDAdminMain.warnings.Visible = false
            elseif child.Name == "PermRank" then
                child.LoadingButton.Visible = true
                child.MainButton.Visible = false

                local Text = child.PlrName.Text
                local UserId = HDAdminMain:GetModule("cf"):GetUserId(Text)

                HDAdminMain.signals.RemovePermRank:InvokeServer({
                    UserId,
                    Text
                })
                HDAdminMain:GetModule("PageModeration"):CreateRanks()
                child.LoadingButton.Visible = false
                child.MainButton.Visible = true
                HDAdminMain.warnings.Visible = false
            elseif child.Name == "Teleport" then
                child.LoadingButton.Visible = true
                child.MainButton.Visible = false

                local Value = child.MainButton.PlaceId.Value

                HDAdminMain.teleportService:Teleport(Value)
                HDAdminMain.teleportService.TeleportInitFailed:Wait()
                child.LoadingButton.Visible = false
                child.MainButton.Visible = true
            end

            v58 = true
        end)
    end
end

HDAdminMain.warnings.Visible = false

function t1.DisplayPagesAccordingToRank(_, _) -- line: 534
    -- upvalues: HDAdminMain (copy), Pages (copy)
    local Home = Pages and Pages:FindFirstChild("Home")

    if Home then
        for v59, v60 in pairs(HDAdminMain.settings.RankRequiredToViewPage) do
            local v61 = Home:FindFirstChild(v59)
            local v62 = tonumber(v60)
            local v63 = v62

            if not v62 then
                v63 = 0
                v62 = 0
            end

            if v61 then
                local RankBlocker = v61.RankBlocker

                if v59 == "About" then
                    v61.RankBlocker.Visible = false
                elseif HDAdminMain.pdata.Rank < v62 then
                    local RankName = HDAdminMain:GetModule("cf"):GetRankName(v62)

                    RankBlocker.Visible = true
                    RankBlocker.Active = false
                    RankBlocker.TextLabel.Text = RankName .. "+"

                    for _, child in pairs(RankBlocker:GetChildren()) do
                        if child:IsA("GuiObject") then
                            child.Visible = false
                        end
                    end

                    if not RankBlocker:GetAttribute("WarningActive") then
                        RankBlocker:SetAttribute("WarningActive", true)
                        RankBlocker.MouseButton1Click:Connect(function() -- line: 559
                            -- upvalues: v63 (ref), RankName (copy), HDAdminMain (copy)
                            HDAdminMain:GetModule("Notices"):Notice("Error", HDAdminMain.hdAdminCoreName, (("Rank '%*' is required to view this page."):format(RankName)))
                            HDAdminMain:GetModule("cf"):CheckPromptRank(v63)
                        end)
                    end
                else
                    v61.RankBlocker.Visible = false
                end
            end
        end
    end
end

function t1.UpdateFont(_) -- line: 571
    -- upvalues: HDAdminMain (copy)
    task.defer(function() -- line: 576
        -- upvalues: HDAdminMain (copy)
        local AppFont = HDAdminMain.settings.AppFont

        if not AppFont then
            return
        end

        local v65 = typeof(AppFont)
        local v66 = if v65 == "number" then Font.fromId(AppFont)
            elseif v65 == "EnumItem" then Font.fromEnum(AppFont)
            elseif v65 == "string" and not AppFont:match("rbxasset") then Font.fromName(AppFont)
            else nil
        local v67 = v66 or Font.new(AppFont)

        if v67.Family == "rbxasset://fonts/families/SourceSansPro.json" then
            return
        end

        local n3 = 0

        for _, descendant in pairs(HDAdminMain.gui:GetDescendants()) do
            if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
                local Parent = descendant.Parent

                Parent = Parent and Parent.Name

                if Parent ~= "Minimise" and Parent ~= "Close" then
                    descendant.FontFace = v67
                    n3 += 1

                    if n3 % 20 == 0 then
                        task.wait()
                    end
                end
            end
        end

        HDAdminMain:GetModule("PageCommands"):CreateCommands()
    end)
end

local MenuTemplates = HDAdminMain.gui.MenuTemplates

for _, child in pairs(MenuTemplates:GetChildren()) do
    if child:IsA("Frame") then
        child.Visible = false
    end
end

return t1
