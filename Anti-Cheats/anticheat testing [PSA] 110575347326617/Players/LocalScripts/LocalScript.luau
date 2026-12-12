-- Path: 솖襎죌쬆냎궈쾲.IIIllllllIIllllllllI.PlayerGui.WalkSpeedPanel.LocalScript
-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent

if not Parent:IsA("ScreenGui") then
    Parent = Instance.new("ScreenGui")
    Parent.Name = "WalkSpeedPanel"
    Parent.ResetOnSpawn = false
    Parent.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

Parent.ResetOnSpawn = false
Parent.DisplayOrder = 120
Parent.IgnoreGuiInset = true

for _, child in ipairs(Parent:GetChildren()) do
    if child ~= script then
        child:Destroy()
    end
end

local WalkSpeedControl = ReplicatedStorage:WaitForChild("WalkSpeedControl")
local t1 = {}
local v1 = {}

local function corner(p1, p2) -- line: 32
    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0, p2 or 6)
    UICorner.Parent = p1

    return UICorner
end

local function stroke(p3) -- line: 39
    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = Color3.fromRGB(70, 70, 90)
    UIStroke.Thickness = 1
    UIStroke.Parent = p3

    return UIStroke
end

local TextButton = Instance.new("TextButton")

TextButton.Name = "OpenBtn"
TextButton.Size = UDim2.fromOffset(132, 30)
TextButton.Position = UDim2.new(1, -142, 0, 8)
TextButton.BackgroundColor3 = Color3.fromRGB(45, 45, 58)
TextButton.Font = Enum.Font.GothamBold
TextButton.TextSize = 13
TextButton.TextColor3 = Color3.new(1, 1, 1)
TextButton.Text = "WalkSpeed"
TextButton.Visible = false
TextButton.Parent = Parent

local UICorner = Instance.new("UICorner")

UICorner.CornerRadius = UDim.new(0, 6)
UICorner.Parent = TextButton

local UIStroke = Instance.new("UIStroke")

UIStroke.Color = Color3.fromRGB(70, 70, 90)
UIStroke.Thickness = 1
UIStroke.Parent = TextButton

local Frame = Instance.new("Frame")

Frame.Name = "Panel"
Frame.Size = UDim2.fromOffset(300, 460)
Frame.Position = UDim2.new(1, -310, 0, 8)
Frame.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
Frame.BorderSizePixel = 0
Frame.Parent = Parent

local UICorner2 = Instance.new("UICorner")

UICorner2.CornerRadius = UDim.new(0, 8)
UICorner2.Parent = Frame

local UIStroke2 = Instance.new("UIStroke")

UIStroke2.Color = Color3.fromRGB(70, 70, 90)
UIStroke2.Thickness = 1
UIStroke2.Parent = Frame

local Frame2 = Instance.new("Frame")

Frame2.Size = UDim2.new(1, 0, 0, 34)
Frame2.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
Frame2.BorderSizePixel = 0
Frame2.Parent = Frame

local UICorner3 = Instance.new("UICorner")

UICorner3.CornerRadius = UDim.new(0, 8)
UICorner3.Parent = Frame2

local Frame3 = Instance.new("Frame")

Frame3.Size = UDim2.new(1, 0, 0, 12)
Frame3.Position = UDim2.new(0, 0, 1, -12)
Frame3.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
Frame3.BorderSizePixel = 0
Frame3.Parent = Frame2

local TextLabel = Instance.new("TextLabel")

TextLabel.BackgroundTransparency = 1
TextLabel.Size = UDim2.new(1, -40, 1, 0)
TextLabel.Position = UDim2.fromOffset(10, 0)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 14
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.Text = "WalkSpeed Control"
TextLabel.Parent = Frame2

local TextButton2 = Instance.new("TextButton")

TextButton2.Name = "Close"
TextButton2.Size = UDim2.fromOffset(26, 26)
TextButton2.Position = UDim2.new(1, -30, 0, 4)
TextButton2.BackgroundColor3 = Color3.fromRGB(170, 55, 55)
TextButton2.Font = Enum.Font.GothamBold
TextButton2.TextSize = 16
TextButton2.TextColor3 = Color3.new(1, 1, 1)
TextButton2.Text = "X"
TextButton2.Parent = Frame2

local UICorner4 = Instance.new("UICorner")

UICorner4.CornerRadius = UDim.new(0, 4)
UICorner4.Parent = TextButton2

local TextBox = Instance.new("TextBox")

TextBox.Name = "AllBox"
TextBox.Size = UDim2.new(0.38, -8, 0, 28)
TextBox.Position = UDim2.fromOffset(8, 42)
TextBox.BackgroundColor3 = Color3.fromRGB(16, 16, 24)
TextBox.Font = Enum.Font.Gotham
TextBox.TextSize = 14
TextBox.TextColor3 = Color3.new(1, 1, 1)
TextBox.PlaceholderText = "Speed"
TextBox.Text = "32"
TextBox.ClearTextOnFocus = false
TextBox.Parent = Frame

local UICorner5 = Instance.new("UICorner")

UICorner5.CornerRadius = UDim.new(0, 6)
UICorner5.Parent = TextBox

local UIStroke3 = Instance.new("UIStroke")

UIStroke3.Color = Color3.fromRGB(70, 70, 90)
UIStroke3.Thickness = 1
UIStroke3.Parent = TextBox

local TextButton3 = Instance.new("TextButton")

TextButton3.Name = "SetAll"
TextButton3.Size = UDim2.new(0.62, -12, 0, 28)
TextButton3.Position = UDim2.new(0.38, 4, 0, 42)
TextButton3.BackgroundColor3 = Color3.fromRGB(90, 70, 200)
TextButton3.Font = Enum.Font.GothamBold
TextButton3.TextSize = 13
TextButton3.TextColor3 = Color3.new(1, 1, 1)
TextButton3.Text = "Set ALL players"
TextButton3.Parent = Frame

local UICorner6 = Instance.new("UICorner")

UICorner6.CornerRadius = UDim.new(0, 6)
UICorner6.Parent = TextButton3

local ScrollingFrame = Instance.new("ScrollingFrame")

ScrollingFrame.Name = "List"
ScrollingFrame.Size = UDim2.new(1, -16, 1, -84)
ScrollingFrame.Position = UDim2.fromOffset(8, 78)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.CanvasSize = UDim2.new()
ScrollingFrame.Parent = Frame

local UIListLayout = Instance.new("UIListLayout")

UIListLayout.Padding = UDim.new(0, 5)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollingFrame

local function setOpen(p4) -- line: 151
    -- upvalues: TextButton (copy), Frame (copy)
    Frame.Visible = p4
    TextButton.Visible = not p4
end

TextButton2.MouseButton1Click:Connect(function() -- line: 156
    -- upvalues: TextButton (copy), Frame (copy)
    Frame.Visible = false
    TextButton.Visible = true
end)
TextButton.MouseButton1Click:Connect(function() -- line: 160
    -- upvalues: WalkSpeedControl (copy), TextButton (copy), Frame (copy)
    Frame.Visible = true
    TextButton.Visible = false
    WalkSpeedControl:FireServer("RequestRefresh")
end)

local function makeRow(p5) -- line: 165
    -- upvalues: WalkSpeedControl (copy)
    local Frame = Instance.new("Frame")

    Frame.Size = UDim2.new(1, -6, 0, 36)
    Frame.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
    Frame.BorderSizePixel = 0

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0, 5)
    UICorner.Parent = Frame

    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(0.42, -4, 1, 0)
    TextLabel.Position = UDim2.fromOffset(8, 0)
    TextLabel.Font = Enum.Font.GothamMedium
    TextLabel.TextSize = 13
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel.Text = p5.name
    TextLabel.Parent = Frame

    local TextBox = Instance.new("TextBox")

    TextBox.Name = "SpeedBox"
    TextBox.Size = UDim2.new(0.22, 0, 0, 24)
    TextBox.Position = UDim2.new(0.44, 0, 0.5, -12)
    TextBox.BackgroundColor3 = Color3.fromRGB(16, 16, 24)
    TextBox.Font = Enum.Font.Gotham
    TextBox.TextSize = 13
    TextBox.TextColor3 = Color3.new(1, 1, 1)
    TextBox.ClearTextOnFocus = false
    TextBox.Text = tostring((math.floor((p5.ws or 16) + 0.5)))
    TextBox.Parent = Frame

    local UICorner2 = Instance.new("UICorner")

    UICorner2.CornerRadius = UDim.new(0, 4)
    UICorner2.Parent = TextBox

    local TextButton = Instance.new("TextButton")

    TextButton.Name = "Apply"
    TextButton.Size = UDim2.new(0.28, -6, 0, 24)
    TextButton.Position = UDim2.new(0.68, 0, 0.5, -12)
    TextButton.BackgroundColor3 = Color3.fromRGB(60, 130, 240)
    TextButton.Font = Enum.Font.GothamBold
    TextButton.TextSize = 12
    TextButton.TextColor3 = Color3.new(1, 1, 1)
    TextButton.Text = "Apply"
    TextButton.Parent = Frame

    local UICorner3 = Instance.new("UICorner")

    UICorner3.CornerRadius = UDim.new(0, 4)
    UICorner3.Parent = TextButton
    TextButton.MouseButton1Click:Connect(function() -- line: 209
        -- upvalues: p5 (copy), TextBox (copy), WalkSpeedControl (copy)
        local v4 = tonumber(TextBox.Text)

        if v4 then
            WalkSpeedControl:FireServer("SetSpeed", p5.name, v4)
        end
    end)

    return Frame
end

local function rebuild(p6) -- line: 219
    -- upvalues: t1 (copy), v1 (ref), ScrollingFrame (copy), makeRow (copy)
    v1 = p6 or {}

    for _, v5 in ipairs(t1) do
        v5:Destroy()
    end

    table.clear(t1)

    for _, v6 in ipairs(v1) do
        local v7 = makeRow(v6)

        v7.Parent = ScrollingFrame
        table.insert(t1, v7)
    end
end

TextButton3.MouseButton1Click:Connect(function() -- line: 233
    -- upvalues: WalkSpeedControl (copy), TextBox (copy)
    local v8 = tonumber(TextBox.Text)

    if v8 then
        WalkSpeedControl:FireServer("SetSpeed", "*", v8)
    end
end)
WalkSpeedControl.OnClientEvent:Connect(function(p7, p8) -- line: 240
    -- upvalues: rebuild (copy)
    if p7 == "Refresh" then
        rebuild(p8)
    end
end)
WalkSpeedControl:FireServer("RequestRefresh")
