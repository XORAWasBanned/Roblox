-- Path: ReplicatedStorage.HDAdminHDClient.Modules.InputHandler
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local MouseMovement, MouseButton1, Touch = Enum.UserInputType.MouseMovement, Enum.UserInputType.MouseButton1, Enum.UserInputType.Touch

HDAdminMain.chatting = false
HDAdminMain.userInputService.TextBoxFocused:connect(function() -- line: 18
    -- upvalues: HDAdminMain (copy)
    HDAdminMain.chatting = true
end)
HDAdminMain.userInputService.TextBoxFocusReleased:connect(function() -- line: 21
    -- upvalues: HDAdminMain (copy)
    HDAdminMain.chatting = false
end)

local ChatInputBarConfiguration = game:GetService("TextChatService"):FindFirstChildOfClass("ChatInputBarConfiguration")

if ChatInputBarConfiguration then
    ChatInputBarConfiguration:GetPropertyChangedSignal("IsFocused"):Connect(function() -- line: 27
        -- upvalues: HDAdminMain (copy), ChatInputBarConfiguration (copy)
        HDAdminMain.chatting = ChatInputBarConfiguration.IsFocused
    end)
end

local t2 = {
    HDAdminMain.gui.MainFrame
}
local v1, Position, Position2, AlsoDragMainFrame

local function dragFrame(p1, p2) -- line: 40
    -- upvalues: HDAdminMain (copy), Position (ref), Position2 (ref), AlsoDragMainFrame (ref)
    local v2 = p1.Position - Position

    p2.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v2.X, Position2.Y.Scale, Position2.Y.Offset + v2.Y)

    if p2.AbsolutePosition.Y < -80 then
        p2.Position += UDim2.new(0, 0, 0, -p2.AbsolutePosition.Y)
    end

    if AlsoDragMainFrame then
        HDAdminMain.gui.MainFrame.Position = p2.Position
    end
end

function t1.MakeFrameDraggable(_, p4) -- line: 50
    -- upvalues: MouseButton1 (copy), Touch (copy), v1 (ref), Position (ref), Position2 (ref), AlsoDragMainFrame (ref)
    local DragBar = p4.DragBar;

    (DragBar:FindFirstChild("Drag") or DragBar).InputBegan:Connect(function(p5) -- line: 53
        -- upvalues: p4 (copy), MouseButton1 (copy), Touch (copy), v1 (ref), Position (ref), Position2 (ref), AlsoDragMainFrame (ref)
        if p5.UserInputType ~= MouseButton1 and p5.UserInputType ~= Touch then
            return
        end

        v1 = p4
        Position = p5.Position
        Position2 = p4.Position
        AlsoDragMainFrame = p4:GetAttribute("AlsoDragMainFrame")
        p5.Changed:Connect(function() -- line: 59
            -- upvalues: p5 (copy), v1 (ref)
            if p5.UserInputState == Enum.UserInputState.End then
                v1 = nil
            end
        end)
    end)
end

for _, v3 in pairs(t2) do
    t1:MakeFrameDraggable(v3)
end

local t3 = {
    "laserEyes"
}

local function checkPressFunctions(p6) -- line: 76
    -- upvalues: HDAdminMain (copy), t3 (copy)
    HDAdminMain.lastHitPosition = p6

    for _, v4 in pairs(t3) do
        HDAdminMain:GetModule("cf"):ActivateClientCommand(v4)
    end
end

HDAdminMain.userInputService.InputChanged:Connect(function(p7, p8) -- line: 84
    -- upvalues: HDAdminMain (copy), MouseMovement (copy), Touch (copy), v1 (ref), dragFrame (copy), checkPressFunctions (copy)
    if (p7.UserInputType == MouseMovement or p7.UserInputType == Touch) and (not p8 or v1) and HDAdminMain.mouseDown and ((HDAdminMain.lastHitPosition - p7.Position).magnitude < 150 or HDAdminMain.device ~= "Mobile") then
        if v1 then
            dragFrame(p7, v1)
        end

        checkPressFunctions(p7.Position)
    end
end)

local CmdBar = HDAdminMain.gui.CmdBar
local TextBox = CmdBar.SearchFrame.TextBox
local t4 = {
    [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.Right] = true,
    [Enum.KeyCode.Up] = true,
    [Enum.KeyCode.Down] = true
}
local t5 = {
    [Enum.KeyCode.Left] = "Left",
    [Enum.KeyCode.Right] = "Right",
    [Enum.KeyCode.Up] = "Forwards",
    [Enum.KeyCode.Down] = "Backwards",
    [Enum.KeyCode.A] = "Left",
    [Enum.KeyCode.D] = "Right",
    [Enum.KeyCode.W] = "Forwards",
    [Enum.KeyCode.S] = "Backwards",
    [Enum.KeyCode.Space] = "Up",
    [Enum.KeyCode.R] = "Up",
    [Enum.KeyCode.Q] = "Down",
    [Enum.KeyCode.LeftControl] = "Down",
    [Enum.KeyCode.F] = "Down"
}

HDAdminMain.movementKeysPressed = {}
HDAdminMain.userInputService.InputBegan:Connect(function(p9, p10) -- line: 104
    -- upvalues: HDAdminMain (copy), MouseButton1 (copy), Touch (copy), v1 (ref), checkPressFunctions (copy), CmdBar (copy), TextBox (copy), t4 (copy), t5 (copy)
    local v7 = (p9.UserInputType == MouseButton1 or p9.UserInputType == Touch) and (if not p10 then not HDAdminMain.mouseDown elseif v1 then not HDAdminMain.mouseDown else false)

    if v7 then
        HDAdminMain.mouseDown = true
        checkPressFunctions(p9.Position)
    elseif not (HDAdminMain.chatting and (not CmdBar.Visible or not (#TextBox.Text < 2))) then
        local v9 = t5[p9.KeyCode]

        if v9 then
            table.insert(HDAdminMain.movementKeysPressed, v9)
        elseif p9.KeyCode == Enum.KeyCode.E then
            for v10, _ in pairs(HDAdminMain.commandSpeeds) do
                if HDAdminMain.commandsActive[v10] then
                    HDAdminMain:GetModule("cf"):EndCommand(v10)
                else
                    HDAdminMain:GetModule("cf"):ActivateClientCommand(v10)
                end
            end
        elseif p9.KeyCode == Enum.KeyCode.Quote or p9.KeyCode == Enum.KeyCode.Semicolon then
            HDAdminMain:GetModule("CmdBar"):ToggleBar(p9.KeyCode)
        end
    end

    if t4[p9.KeyCode] then
        HDAdminMain:GetModule("CmdBar"):PressedArrowKey(p9.KeyCode)
    end
end)
HDAdminMain.userInputService.InputEnded:Connect(function(p11, _) -- line: 129
    -- upvalues: HDAdminMain (copy), MouseButton1 (copy), Touch (copy), t5 (copy)
    local v11 = t5[p11.KeyCode]

    if p11.UserInputType == MouseButton1 or p11.UserInputType == Touch then
        HDAdminMain.mouseDown = false
    elseif v11 then
        for v12, v13 in pairs(HDAdminMain.movementKeysPressed) do
            if v13 == v11 then
                table.remove(HDAdminMain.movementKeysPressed, v12)
            end
        end
    end
end)

local Humanoid = (HDAdminMain.player.Character or HDAdminMain.player.CharacterAdded:Wait()):WaitForChild("Humanoid")
local Events = HDAdminMain:GetModule("Events")

if HDAdminMain.device ~= "Computer" then
    Events:New("DoubleJumped", Humanoid).Event:Connect(function() -- line: 148
        -- upvalues: HDAdminMain (copy)
        for v14, _ in pairs(HDAdminMain.commandSpeeds) do
            if HDAdminMain.commandsActive[v14] then
                HDAdminMain:GetModule("cf"):EndCommand(v14)
            else
                HDAdminMain:GetModule("cf"):ActivateClientCommand(v14)
            end
        end
    end)
end

return t1
