-- Path: Workspace.Model.TK's Vision GT.A-Chassis Tune.A-Chassis Interface.AC6_Controls_Module.Controls_AC6
-- https://lua.expert

script.Parent.Parent:WaitForChild("Controls")
script.Parent.Parent:WaitForChild("ControlsOpen")
script.Parent:WaitForChild("Window")
script.Parent:WaitForChild("Toggle")

local Value = script.Parent.Parent.Car.Value
local v1 = require(Value["A-Chassis Tune"])
local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent
local Controls = script.Parent.Parent.Controls
local README = require(Value["A-Chassis Tune"].README)

Parent.Window["//INSPARE"].Text = "A-Chassis " .. README .. " by //INSPARE"

local v2 = false
local KeyCode = nil
local UserInputType = nil
local v3 = false

for v4, v5 in pairs(v1.Peripherals) do
    script.Parent.Parent.Controls:WaitForChild(v4)

    local v6 = Parent.Window.Content[v4]

    v6.Text = v5 .. "%"
    v6.S.CanvasPosition = Vector2.new(v5 * (v6.S.CanvasSize.X.Offset - v6.S.Size.X.Offset) / 100, 0)
    v6.S.Changed:connect(function(p1) -- line: 35
        -- upvalues: Controls (copy), v4 (copy), v6 (copy)
        if p1 ~= "CanvasPosition" then
            return
        end

        Controls[v4].Value = math.floor(100 * v6.S.CanvasPosition.x / (v6.S.CanvasSize.X.Offset - v6.S.Size.X.Offset))
        v6.Text = Controls[v4].Value .. "%"
    end)
end

for v9, v10 in pairs(v1.Controls) do
    script.Parent.Parent.Controls:WaitForChild(v9)

    local v11 = Parent.Window.Content[v9]

    v11.Text = v10.Name
    v11.MouseButton1Click:connect(function() -- line: 47
        -- upvalues: Parent (copy), Controls (copy), KeyCode (ref), UserInputType (ref), v3 (ref), v9 (copy), v11 (copy)
        script.Parent.Parent.ControlsOpen.Value = true
        Parent.Window.Overlay.Visible = true
        v3 = true

        repeat
            wait()
        until KeyCode ~= nil

        local v12 = KeyCode ~= Enum.KeyCode.Return

        v12 = v12 and KeyCode ~= Enum.KeyCode.KeypadEnter

        if v12 then
            if string.find(v9, "Contlr") ~= nil then
                if UserInputType.Name:find("Gamepad") then
                    Controls[v9].Value = KeyCode.Name
                    v11.Text = KeyCode.Name
                else
                    Parent.Window.Error.Visible = true
                end
            elseif v9 == "MouseThrottle" or v9 == "MouseBrake" then
                local v13 = UserInputType == Enum.UserInputType.MouseButton1

                if not v13 then
                    v13 = UserInputType == Enum.UserInputType.MouseButton2
                end

                if v13 then
                    Controls[v9].Value = UserInputType.Name
                    v11.Text = UserInputType.Name
                else
                    Parent.Window.Error.Visible = true
                end
            elseif UserInputType == Enum.UserInputType.Keyboard then
                Controls[v9].Value = KeyCode.Name
                v11.Text = KeyCode.Name
            else
                Parent.Window.Error.Visible = true
            end
        end

        KeyCode = nil
        UserInputType = nil
        v3 = false
        wait(0.2)
        Parent.Window.Overlay.Visible = false
        script.Parent.Parent.ControlsOpen.Value = false
    end)
end

Parent.Window.Error.Changed:connect(function(p2) -- line: 85
    -- upvalues: Parent (copy)
    if p2 == "Visible" then
        wait(3)
        Parent.Window.Error.Visible = false
    end
end)
UserInputService.InputBegan:connect(function(p3) -- line: 92
    -- upvalues: KeyCode (ref), UserInputType (ref), v3 (ref)
    if v3 then
        KeyCode = p3.KeyCode
        UserInputType = p3.UserInputType
    end
end)
UserInputService.InputChanged:connect(function(p4) -- line: 93
    -- upvalues: KeyCode (ref), UserInputType (ref), v3 (ref)
    if v3 and (p4.KeyCode == Enum.KeyCode.Thumbstick1 or p4.KeyCode == Enum.KeyCode.Thumbstick2) then
        KeyCode = p4.KeyCode
        UserInputType = p4.UserInputType
    end
end)
Parent.Toggle.MouseButton1Click:connect(function() -- line: 96
    -- upvalues: Parent (copy), v2 (ref)
    v2 = not v2

    if v2 then
        Parent.Toggle.BackgroundColor3 = Color3.new(1, 0.3333333333333333, 0.5)
        Parent.Window:TweenPosition(UDim2.new(0.5, -250, 0.5, -250), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.7, true)
    else
        Parent.Toggle.BackgroundColor3 = Color3.new(1, 0.6666666666666666, 0)
        Parent.Window:TweenPosition(UDim2.new(0.5, -250, 0, -500), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.7, true)
    end
end)
Parent.Window.Tabs.Keyboard.MouseButton1Click:connect(function() -- line: 107
    -- upvalues: Parent (copy)
    Parent.Window.Content:TweenPosition(UDim2.new(0, 0, 0, 60), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
    Parent.Window.Tabs.Keyboard:TweenPosition(UDim2.new(0, 5, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
    Parent.Window.Tabs.Mouse:TweenPosition(UDim2.new(0, 120, 0, -5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
    Parent.Window.Tabs.Controller:TweenPosition(UDim2.new(0, 235, 0, -5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
end)
Parent.Window.Tabs.Mouse.MouseButton1Click:connect(function() -- line: 114
    -- upvalues: Parent (copy)
    Parent.Window.Content:TweenPosition(UDim2.new(-1, 0, 0, 60), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
    Parent.Window.Tabs.Keyboard:TweenPosition(UDim2.new(0, 5, 0, -5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
    Parent.Window.Tabs.Mouse:TweenPosition(UDim2.new(0, 120, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
    Parent.Window.Tabs.Controller:TweenPosition(UDim2.new(0, 235, 0, -5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
end)
Parent.Window.Tabs.Controller.MouseButton1Click:connect(function() -- line: 121
    -- upvalues: Parent (copy)
    Parent.Window.Content:TweenPosition(UDim2.new(-2, 0, 0, 60), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
    Parent.Window.Tabs.Keyboard:TweenPosition(UDim2.new(0, 5, 0, -5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
    Parent.Window.Tabs.Mouse:TweenPosition(UDim2.new(0, 120, 0, -5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
    Parent.Window.Tabs.Controller:TweenPosition(UDim2.new(0, 235, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)
end)
wait(0.5)
Parent.Toggle:TweenPosition(UDim2.new(0, 50, 1, -30), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, false)

for _ = 1, 6 do
    Parent.Toggle.BackgroundColor3 = Color3.new(0.39215686274509803, 0.39215686274509803, 0.39215686274509803)
    wait(0.2)

    if v2 then
        Parent.Toggle.BackgroundColor3 = Color3.new(1, 0.3333333333333333, 0.5)
    else
        Parent.Toggle.BackgroundColor3 = Color3.new(1, 0.6666666666666666, 0)
    end

    wait(0.2)
end
