-- Path: Workspace.Model.TK's Vision GT.A-Chassis Tune.A-Chassis Interface.AC6_Stock_Gauges.Gauges_AC6
-- https://lua.expert

script.Parent:WaitForChild("Speedo")
script.Parent:WaitForChild("Tach")
script.Parent:WaitForChild("ln")
script.Parent:WaitForChild("Gear")
script.Parent:WaitForChild("Speed")

local Value = script.Parent.Parent.Car.Value

Value.DriveSeat.HeadsUpDisplay = false

local v1 = require(Value["A-Chassis Tune"])
local PeakRPM, Redline = v1.PeakRPM, v1.Redline
local v3 = math.ceil(Redline / 1000)
local t1 = {}

if v1.Config == "FWD" or v1.Config == "AWD" then
    if Value.Wheels:FindFirstChild("FL") ~= nil then
        table.insert(t1, Value.Wheels.FL)
    end

    if Value.Wheels:FindFirstChild("FR") ~= nil then
        table.insert(t1, Value.Wheels.FR)
    end

    if Value.Wheels:FindFirstChild("F") ~= nil then
        table.insert(t1, Value.Wheels.F)
    end
end

if v1.Config == "RWD" or v1.Config == "AWD" then
    if Value.Wheels:FindFirstChild("RL") ~= nil then
        table.insert(t1, Value.Wheels.RL)
    end

    if Value.Wheels:FindFirstChild("RR") ~= nil then
        table.insert(t1, Value.Wheels.RR)
    end

    if Value.Wheels:FindFirstChild("R") ~= nil then
        table.insert(t1, Value.Wheels.R)
    end
end

local n1 = 0

for _, v4 in pairs(t1) do
    if n1 < v4.Size.x then
        n1 = v4.Size.x
    end
end

local v6 = math.ceil(n1 * 3.141592653589793 * Redline / 60 / v1.Ratios[#v1.Ratios] / v1.FinalDrive)
local v9 = math.max(math.ceil(v6 / 200) * 20, 20)

for i = 0, v3 * 2 do
    local v10 = script.Parent.ln:clone()

    v10.Parent = script.Parent.Tach
    v10.Rotation = i * 225 / (v3 * 2) + 45
    v10.Num.Text = i / 2
    v10.Num.Rotation = -v10.Rotation

    if math.floor(PeakRPM / 500) * 500 <= i * 500 then
        v10.Frame.BackgroundColor3 = Color3.new(1, 0, 0)

        if i < v3 * 2 then
            ln2 = v10:clone()
            ln2.Parent = script.Parent.Tach
            ln2.Rotation = (i + 0.5) * 225 / (v3 * 2) + 45
            ln2.Num:Destroy()
            ln2.Visible = true
        end
    end

    if i % 2 == 0 then
        v10.Frame.Size = UDim2.new(0, 3, 0, 10)
        v10.Frame.Position = UDim2.new(0, -1, 0, 100)
        v10.Num.Visible = true
    else
        v10.Num:Destroy()
    end

    v10.Visible = true
end

for i = 1, 90 do
    local v12 = script.Parent.ln:clone()

    v12.Parent = script.Parent.Speedo
    v12.Rotation = i / 90 * 225 + 45

    if i % 2 == 0 then
        v12.Frame.Size = UDim2.new(0, 2, 0, 10)
        v12.Frame.Position = UDim2.new(0, -1, 0, 100)
    else
        v12.Frame.Size = UDim2.new(0, 3, 0, 5)
    end

    v12.Num:Destroy()
    v12.Visible = true
end

for i = 0, v6, v9 do
    local v13 = script.Parent.ln:clone()

    v13.Parent = script.Parent.Speedo
    v13.Rotation = i / v6 * 225 + 45
    v13.Num.Text = i
    v13.Num.Rotation = -v13.Rotation
    v13.Frame:Destroy()
    v13.Num.Visible = true
    v13.Visible = true
end

if script.Parent.Parent.IsOn.Value then
    script.Parent:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 1, true)
end

script.Parent.Parent.IsOn.Changed:connect(function() -- line: 113
    if script.Parent.Parent.IsOn.Value then
        script.Parent:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 1, true)
    end
end)
script.Parent.Parent.Values.RPM.Changed:connect(function() -- line: 119
    -- upvalues: v3 (copy)
    script.Parent.Tach.Needle.Rotation = math.min(1, script.Parent.Parent.Values.RPM.Value / (v3 * 1000)) * 225 + 45
end)
script.Parent.Parent.Values.Gear.Changed:connect(function() -- line: 123
    local Value = script.Parent.Parent.Values.Gear.Value

    if Value == 0 then
        Value = "N"
    elseif Value == -1 then
        Value = "R"
    end

    script.Parent.Gear.Text = Value
end)
script.Parent.Parent.Values.TCS.Changed:connect(function() -- line: 131
    if script.Parent.Parent.Values.TCS.Value then
        script.Parent.TCS.TextColor3 = Color3.new(1, 0.6666666666666666, 0)
        script.Parent.TCS.TextStrokeColor3 = Color3.new(1, 0.6666666666666666, 0)

        if script.Parent.Parent.Values.TCSActive.Value then
            wait()
            script.Parent.TCS.Visible = not script.Parent.TCS.Visible
        else
            wait()
            script.Parent.TCS.Visible = false
        end
    else
        script.Parent.TCS.Visible = true
        script.Parent.TCS.TextColor3 = Color3.new(1, 0, 0)
        script.Parent.TCS.TextStrokeColor3 = Color3.new(1, 0, 0)
    end
end)
script.Parent.Parent.Values.TCSActive.Changed:connect(function() -- line: 149
    if script.Parent.Parent.Values.TCSActive.Value and script.Parent.Parent.Values.TCS.Value then
        wait()
        script.Parent.TCS.Visible = not script.Parent.TCS.Visible
    elseif script.Parent.Parent.Values.TCS.Value then
        wait()
        script.Parent.TCS.Visible = false
    else
        wait()
        script.Parent.TCS.Visible = true
    end
end)
script.Parent.TCS.Changed:connect(function() -- line: 162
    if script.Parent.Parent.Values.TCSActive.Value and script.Parent.Parent.Values.TCS.Value then
        wait()
        script.Parent.TCS.Visible = not script.Parent.TCS.Visible
    elseif not script.Parent.Parent.Values.TCS.Value then
        wait()
        script.Parent.TCS.Visible = true
    end
end)
script.Parent.Parent.Values.PBrake.Changed:connect(function() -- line: 172
    script.Parent.PBrake.Visible = script.Parent.Parent.Values.PBrake.Value
end)
script.Parent.Parent.Values.TransmissionMode.Changed:connect(function() -- line: 176
    if script.Parent.Parent.Values.TransmissionMode.Value == "Auto" then
        script.Parent.TMode.Text = "A/T"
        script.Parent.TMode.BackgroundColor3 = Color3.new(1, 0.6666666666666666, 0)
    else
        script.Parent.TMode.Text = "M/T"
        script.Parent.TMode.BackgroundColor3 = Color3.new(1, 0.3333333333333333, 0.5)
    end
end)
script.Parent.Parent.Values.Velocity.Changed:connect(function(_) -- line: 186
    -- upvalues: v6 (copy)
    script.Parent.Speedo.Needle.Rotation = math.min(1, script.Parent.Parent.Values.Velocity.Value.Magnitude / v6) * 225 + 45
    script.Parent.Speed.Text = math.floor(script.Parent.Parent.Values.Velocity.Value.Magnitude) .. " SPS"
end)
