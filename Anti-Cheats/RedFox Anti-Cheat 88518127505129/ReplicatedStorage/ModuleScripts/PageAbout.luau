-- Path: ReplicatedStorage.HDAdminHDClient.Modules.GUIs.PageAbout
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local loadModule = HDAdminMain.loadModule
local cf = loadModule("cf")
local Credits = loadModule("Credits")
local Updates = loadModule("Updates")
local Pages = HDAdminMain.gui.MainFrame.Pages
local About = Pages.About
local _, Updates2, Credits2 = About.Info, About.Updates, About.Credits
local Info = About.Soon.Info
local UIListLayout = Info:FindFirstChildOfClass("UIListLayout")
local MessageFrame, LinkFrame, VersionInfo = Info.MessageFrame, Info.LinkFrame, Info.VersionInfo

if UIListLayout then
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
end

for v1, v2 in pairs({ VersionInfo, MessageFrame, LinkFrame }) do
    v2.LayoutOrder = v1
end

MessageFrame.Message2.Text = "✅ <b>Compliant with Oct 2026 TextChatService updates</b>"

local LocalScript = LinkFrame.TextBox:FindFirstChildOfClass("LocalScript")

if LocalScript then
    LocalScript:Destroy()
end

LinkFrame.TextBox.Text = "create.roblox.com/store/asset/88440273815249/HD-Admin-v131"

local Frame = Instance.new("Frame")

Frame.Name = "Spacer"
Frame.LayoutOrder = 4
Frame.BackgroundTransparency = 1
Frame.Parent = Info

local clone = MessageFrame:Clone()

clone.Name = "V2Message"
clone.LayoutOrder = 5
clone.Message2.Text = "<b>We've released HD Admin v2 into Beta:</b>"
clone.Parent = Info

local clone2 = LinkFrame:Clone()

clone2.Name = "TryLink"
clone2.LayoutOrder = 6

local LocalScript2 = clone2.TextBox:FindFirstChildOfClass("LocalScript")

if LocalScript2 then
    LocalScript2:Destroy()
end

clone2.TextBox.Text = "roblox.com/games/start?placeId=106966695720565"
clone2.Parent = Info

local ImageLabel = Instance.new("ImageLabel")

ImageLabel.Name = "Banner"
ImageLabel.LayoutOrder = 7
ImageLabel.BackgroundTransparency = 1
ImageLabel.Image = "rbxassetid://130389915526594"
ImageLabel.ScaleType = Enum.ScaleType.Fit

local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

UIAspectRatioConstraint.AspectRatio = 1.8222222222222222
UIAspectRatioConstraint.AspectType = Enum.AspectType.FitWithinMaxSize
UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Width
UIAspectRatioConstraint.Parent = ImageLabel

local UICorner = Instance.new("UICorner")

UICorner.CornerRadius = UDim.new(0, 4)
UICorner.Parent = ImageLabel
ImageLabel.Parent = Info

local t2 = {
    VersionInfo,
    MessageFrame,
    LinkFrame,
    clone,
    clone2
}

local function relayout() -- line: 89
    -- upvalues: Info (copy), UIListLayout (copy), Frame (copy), ImageLabel (copy), t2 (copy)
    local Y = Info.AbsoluteSize.Y

    if Y <= 0 then
        return
    end

    local v4 = math.floor(Y * 0.085)
    local v7 = math.max(3, (math.floor(Y * 0.012)))

    if UIListLayout then
        UIListLayout.Padding = UDim.new(0, v7)
    end

    for _, v8 in pairs(t2) do
        v8.Size = UDim2.new(1, 0, 0, v4)
    end

    Frame.Size = UDim2.new(1, 0, 0, v7 * 2)

    local v9 = v4 * #t2 + v7 * 2 + v7 * (#t2 + 1)

    ImageLabel.Size = UDim2.new(1, 0, 0, (math.max(v4 * 2, Y - v9)))
end

Info:GetPropertyChangedSignal("AbsoluteSize"):Connect(relayout)
task.defer(relayout)

local Notice = Pages.Home.About.Notice

task.defer(function() -- line: 116
    -- upvalues: HDAdminMain (copy), About (copy), Info (copy), Notice (copy)
    local VERSION = HDAdminMain:GetModule("VERSION")
    local v12 = VERSION.getAppVersion()
    local v13 = VERSION.getLatestVersion()
    local v14 = VERSION.isUpToDate()
    local LastCheckedVersion = HDAdminMain.pdata.LastCheckedVersion
    local v15 = HDAdminMain:GetModule("cf"):WaitForLoadedRank()
    local v16 = LastCheckedVersion == v13
    local v18 = if v14 then ("✅  <b>%*</b> - Your HD Admin is up-to-date!"):format(v12) else ("⚠️  <b>%*</b> - Your HD Admin requires updating"):format(v12)
    local v17 = if v14 then Color3.fromRGB(85, 255, 127) else Color3.fromRGB(255, 83, 83)
    local VersionInfo = Info.VersionInfo
    local Dashboard = HDAdminMain:GetModule("TopbarIcons").Dashboard

    VersionInfo.TextLabel.Text = v18
    VersionInfo.BackgroundColor3 = v17
    VersionInfo.UIStroke.Color = v17

    if not v16 and v15 and v15 >= 1 and HDAdminMain.userInputService.KeyboardEnabled and Dashboard then
        local v19 = HDAdminMain:GetModule("Signal").new()

        Dashboard:notify(v19)
        Notice.Visible = true
        About:GetPropertyChangedSignal("Visible"):Once(function() -- line: 138
            -- upvalues: v19 (copy), HDAdminMain (copy), Notice (copy)
            v19:Fire()
            Notice.Visible = false
            HDAdminMain.signals.UpdateSavedVersion:FireServer()
        end)
    end

    if not v14 and v15 == 5 then
        task.delay(2, function() -- line: 146
            -- upvalues: HDAdminMain (copy)
            HDAdminMain:GetModule("Notices"):Notice("Notice", HDAdminMain.hdAdminCoreName, "A new version of HD Admin is available. Enable AutoUpdate to benefit from the latest changes.", {
                "CallFunctionOnClick",
                function() -- line: 147
                    -- upvalues: HDAdminMain (copy)
                    HDAdminMain:GetModule("GUIs"):ShowSpecificPage("About", "Soon")
                end
            })
        end)
    end
end)

function t1.UpdateRankName(_) -- line: 156
end

function t1.UpdateProfileIcon(_) -- line: 159
end

local Template = Updates2.Template

Template.Visible = false

function t1.CreateUpdates(_) -- line: 165
    -- upvalues: cf (copy), Updates (copy), Updates2 (copy), Template (copy)
    cf:ClearPage(Updates2)

    local n1 = 0

    for _, v20 in pairs(Updates) do
        n1 += #v20

        local n2 = 0

        for v21, v22 in pairs(v20) do
            local clone = Template:Clone()

            if v21 == 1 then
                n2 = v22[1]
                clone.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                clone.TextLabel.Text = v22[2]
                clone.BackgroundTransparency = 0.93
            else
                clone.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                clone.BackgroundTransparency = 1

                if v21 % 2 == 0 then
                    clone.BackgroundTransparency -= 0.01
                end

                clone.TextLabel.Text = v22[1]

                if os.time() - 907200 < n2 then
                    clone.New.Visible = true
                    clone.TextLabel.Position = UDim2.new(0.16, 0, 0.15, 0)
                    clone.TextLabel.Size = UDim2.new(0.8, 0, 0.7, 0)
                end
            end

            clone.Visible = true
            clone.Parent = Updates2
        end
    end

    Updates2.CanvasSize = UDim2.new(0, 0, 0, n1 * Template.AbsoluteSize.Y)
end

local Template2 = Credits2.Template

Template2.Visible = false

function t1.UpdateContributors(_) -- line: 204
    -- upvalues: HDAdminMain (copy), Credits (copy)
    local t3 = {}

    for v23, v24 in pairs(HDAdminMain.infoOnAllCommands.Contributors) do
        table.insert(t3, {
            v23,
            v24
        })
    end

    table.sort(t3, function(p5, p6) -- line: 218
        return p5[2] > p6[2]
    end)

    for _, v25 in pairs(t3) do
        local t5 = {
            v25[1],
            { "Commands: " .. v25[2] }
        }

        table.insert(Credits[3], t5)
    end
end

function t1.CreateCredits(_) -- line: 225
    -- upvalues: cf (copy), Credits (copy), Credits2 (copy), Template (copy), Template2 (copy)
    cf:ClearPage(Credits2)

    local n3 = 0

    for _, v27 in pairs(Credits) do
        local v28 = n3
        local n4 = 6

        for v29, v30 in pairs(v27) do
            local clone

            if v29 == 1 then
                clone = Template:Clone()
                n4 = v30[1]
                clone.BackgroundTransparency = 0.93
                clone.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                clone.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                clone.TextLabel.Text = v30[2]
                clone.Parent = Credits2
            else
                clone = Template2:Clone()
                clone.Parent = Credits2
                clone.UIAspectRatioConstraint.AspectRatio = n4
                clone.BackgroundTransparency = 1

                if v29 % 2 == 0 then
                    clone.BackgroundTransparency -= 0.01
                end

                clone.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                clone.PlrName.Text = v30[1]
                clone.PlayerImage.Image = cf:GetUserImage(cf:GetUserId(v30[1]))

                local Y = clone.PlayerImage.AbsoluteSize.Y

                clone.PlayerImage.Size = UDim2.new(0, Y, 1, 0)

                for i = 1, 3 do
                    local v31 = clone:FindFirstChild("Desc" .. i)

                    if v31 then
                        local v32 = v30[2][i]

                        if v32 then
                            v31.Text = v32
                        else
                            v31.Text = ""
                        end

                        local v33 = Y * 1.15
                        local v34, v35, v36

                        if n4 <= 5 then
                            v34 = (i - 1) * 0.25 + 0.33
                            v35 = 0.255
                            v36 = 0.31
                        else
                            v34 = (i - 1) * 0.25 + 0.36
                            v35 = 0.26
                            v36 = 0.32
                        end

                        v31.Position = UDim2.new(0, v33, v34, 0)
                        v31.Size = UDim2.new(0.75, 0, v35, 0)
                        clone.PlrName.Position = UDim2.new(0, v33, clone.PlrName.Position.Y.Scale, clone.PlrName.Position.Y.Offset)
                        clone.PlrName.Size = UDim2.new(0.75, 0, v36, 0)
                    end
                end
            end

            clone.Name = "Label"
            clone.Visible = true
            v28 += clone.AbsoluteSize.Y
            n3 = v28
        end
    end

    Credits2.CanvasSize = UDim2.new(0, 0, 0, n3)
end

return t1
