-- Path: ReplicatedStorage.HDAdminHDClient.Modules.Messages
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local Folder = Instance.new("Folder")

Folder.Name = "MessageContainer"
Folder.Parent = HDAdminMain.gui

local t2 = {
    "Messages",
    "Hints"
}

for _, v1 in pairs(t2) do
    local Frame = Instance.new("Frame")

    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.Position = UDim2.new(0, 0, 0, 0)
    Frame.BackgroundTransparency = 1
    Frame.Name = v1

    if v1 == "Hints" then
        Instance.new("UIListLayout").Parent = Frame
    end

    Frame.Parent = Folder
end

local function getTargetProp(p1) -- line: 30
    if p1:IsA("Frame") then
        return "BackgroundTransparency"
    end

    if p1:IsA("TextLabel") then
        return "TextTransparency"
    end

    if p1:IsA("ImageLabel") then
        return "ImageTransparency"
    end
end

local function displayMessages(p2, p3, p4) -- line: 40
    -- upvalues: HDAdminMain (copy)
    for _, v2 in pairs(p2) do
        local v3 = if v2:IsA("Frame") and p3 < 0.35 then 0.35 else p3
        local v4 = if v2:IsA("Frame") then "BackgroundTransparency"
            elseif v2:IsA("TextLabel") then "TextTransparency"
            elseif v2:IsA("ImageLabel") then "ImageTransparency"
            else nil
        local t3 = {
            [v4] = v3
        }

        HDAdminMain.tweenService:Create(v2, TweenInfo.new(p4), t3):Play()
    end

    wait(p4)
end

local function getMessageAppearOrder(p5) -- line: 52
    return {
        { p5.Bg },
        {
            p5.Title,
            p5.SubTitle,
            p5.Pic
        },
        { p5.Desc }
    }
end

function t1.Message(_, p7) -- line: 64
    -- upvalues: HDAdminMain (copy), Folder (copy), displayMessages (copy), getMessageAppearOrder (copy)
    local Messages = Folder.Messages
    local v5 = p7[1]
    local v6 = p7[2]
    local v7 = p7[3]
    local v8 = p7[4]
    local v9 = p7[5]
    local v10 = p7[6]
    local clone = HDAdminMain.templates.Message:Clone()

    for _, child in pairs(clone:GetChildren()) do
        local v11 = if child:IsA("Frame") then "BackgroundTransparency"
            elseif child:IsA("TextLabel") then "TextTransparency"
            elseif child:IsA("ImageLabel") then "ImageTransparency"
            else nil

        child[v11] = 1
    end

    clone.Visible = true

    if v6 == "Countdown" then
        local t4 = {
            clone.Bg,
            clone.Title,
            clone.Desc
        }

        clone.Title.Text = "Countdown"
        clone.Title.TextColor3 = Color3.fromRGB(200, 200, 200)
        clone.Desc.TextColor3 = v10
        clone.Parent = Messages
        spawn(function() -- line: 87
            -- upvalues: t4 (copy), displayMessages (copy)
            displayMessages(t4, 0, 0.4)
        end)

        for i = 1, v9 do
            clone.Desc.Text = v9 + 1 - i
            wait(1)
        end

        displayMessages(t4, 1, 0.4)
    else
        clone.Title.Text = v7
        clone.SubTitle.Text = v7
        clone.Desc.Text = v9
        clone.Desc.TextColor3 = v10

        if v6 == "Server" or v5 == nil then
            clone.Pic.Visible = false
            clone.SubTitle.Visible = false
        else
            local TextSize = HDAdminMain.textService:GetTextSize(v7, clone.Title.TextSize, clone.Title.Font, Vector2.new(0, 0))

            clone.Pic.Position = UDim2.new(0.5, -(TextSize.X / 2 + 75))
            clone.Pic.Image = HDAdminMain:GetModule("cf"):GetUserImage(v5.UserId)
            clone.SubTitle.Text = v8
        end

        clone.Parent = Messages

        local v12 = getMessageAppearOrder(clone)

        for i = 1, #v12 do
            displayMessages(v12[i], 0, 0.4)
        end

        wait(HDAdminMain:GetModule("cf"):GetMessageTime(v9))

        for i = 1, #v12 do
            displayMessages(v12[#v12 + 1 - i], 1, 0.4)
        end
    end

    clone:Destroy()
end

function t1.Hint(_, p9) -- line: 125
    -- upvalues: HDAdminMain (copy), Folder (copy), displayMessages (copy)
    local Hints = Folder.Hints
    local v14 = p9[1]
    local v15 = p9[2]
    local v16 = p9[3]
    local t5 = {}
    local clone = HDAdminMain.templates.Hint:Clone()

    for _, child in pairs(clone:GetChildren()) do
        local v17 = if child:IsA("Frame") then "BackgroundTransparency"
            elseif child:IsA("TextLabel") then "TextTransparency"
            elseif child:IsA("ImageLabel") then "ImageTransparency"
            else nil

        child[v17] = 1
        table.insert(t5, child)
    end

    clone.Desc.Text = v15
    clone.Desc.TextColor3 = v16
    clone.Parent = Hints
    clone.Visible = true

    if v14 == "Countdown" then
        spawn(function() -- line: 145
            -- upvalues: t5 (copy), displayMessages (copy)
            displayMessages(t5, 0, 0.6)
        end)

        for i = 1, v15 do
            clone.Desc.Text = v15 + 1 - i
            wait(1)
        end
    else
        clone.Desc.Text = v15
        clone.Desc.TextColor3 = v16
        clone.Parent = Hints
        displayMessages(t5, 0, 0.6)
        wait(HDAdminMain:GetModule("cf"):GetMessageTime(v15))
    end

    displayMessages(t5, 1, 0.6)
    clone:Destroy()
end

function t1.GlobalAnnouncement(_, p11) -- line: 168
    -- upvalues: HDAdminMain (copy), Folder (copy), displayMessages (copy), getMessageAppearOrder (copy)
    local Messages = Folder.Messages
    local clone = HDAdminMain.templates.GlobalAnnouncement:Clone()
    local DisplayFrom = p11.DisplayFrom

    for _, child in pairs(clone:GetChildren()) do
        local v18 = if child:IsA("Frame") then "BackgroundTransparency"
            elseif child:IsA("TextLabel") then "TextTransparency"
            elseif child:IsA("ImageLabel") then "ImageTransparency"
            else nil

        child[v18] = 1
    end

    clone.Visible = true
    clone.Title.Text = p11.Title
    clone.Pic.Visible = DisplayFrom
    clone.SubTitle.Visible = DisplayFrom

    local TextSize = HDAdminMain.textService:GetTextSize(clone.SubTitle.Text, clone.SubTitle.TextSize, clone.SubTitle.Font, Vector2.new(0, 0))

    clone.Pic.Position = UDim2.new(0.5, -(TextSize.X / 2 + 30), 0, 60)

    if DisplayFrom then
        clone.Pic.Image = HDAdminMain:GetModule("cf"):GetUserImage(p11.SenderId)
        clone.SubTitle.Text = "From " .. p11.SenderName
    end

    clone.Desc.TextColor3 = Color3.new(p11.Color[1], p11.Color[2], p11.Color[3])
    clone.Desc.Text = p11.Message
    clone.Parent = Messages

    local v19 = getMessageAppearOrder(clone)

    for i = 1, #v19 do
        displayMessages(v19[i], 0, 0.4)
    end

    wait(HDAdminMain:GetModule("cf"):GetMessageTime(p11.Message) * 1.5)

    for i = 1, #v19 do
        displayMessages(v19[#v19 + 1 - i], 1, 0.4)
    end

    clone:Destroy()
end

function t1.ClearMessageContainer(_) -- line: 206
    -- upvalues: Folder (copy)
    for _, child in pairs(Folder:GetChildren()) do
        for _, child in pairs(child:GetChildren()) do
            if child:IsA("Frame") then
                child.Visible = false
            end
        end
    end
end

return t1
