-- Path: Workspace.Model.TK's Vision GT.A-Chassis Tune.A-Chassis Interface.Inspare_Splash.Inspare_Splash
-- https://lua.expert

wait(0.2)

local v1 = false

coroutine.resume(coroutine.create(function() -- line: 4
    -- upvalues: v1 (ref)
    local n1 = 0
    local n2 = 1

    while true do
        if wait(0.05) then
            n1 += 1

            if n1 >= 10 then
                n1 = 0
            end

            n2 = if v1 then math.min(1, n2 + 0.05) else math.max(0, n2 - 0.05)

            for _, child in pairs(script.Parent.Frame:GetChildren()) do
                child.Frame.ImageLabel.ImageTransparency = n2
                child.Frame.ImageLabel.Position = UDim2.new(-(n1 % 3), 0, -math.floor(n1 / 3), 0)

                if v1 then
                    child.BackgroundTransparency = n2 * 0.5 + 0.5
                    child.Frame.ImageLabel.BackgroundTransparency = n2
                end
            end

            if v1 then
                script.Parent.IN.TextTransparency = n2
                script.Parent.SPARE.TextTransparency = n2
            end

            if not v1 or n2 ~= 1 then
                continue
            end
        end

        break
    end

    script.Parent:Destroy()
end))
game:GetService("RunService").RenderStepped:connect(function() -- line: 34
    for _, child in pairs(script.Parent.Frame:GetChildren()) do
        child.Frame.Position = UDim2.new(0, -250 - child.Position.X.Offset - script.Parent.Frame.Position.X.Offset, 0, -136 - child.Position.Y.Offset)
    end
end)
script.Parent.Frame:TweenPosition(UDim2.new(0, -100, 0, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 10)
script.Parent.IN:TweenPosition(UDim2.new(0.5, -74, 0.5, 100), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 10)
script.Parent.SPARE:TweenPosition(UDim2.new(0.5, 6, 0.5, 100), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 10)
script.Parent.Frame.B:TweenPosition(UDim2.new(0.5, -44, 0.5, -134), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3)
script.Parent.Frame.C:TweenPosition(UDim2.new(0.5, -44, 0.5, -134), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3)
script.Parent.Frame.D:TweenPosition(UDim2.new(0.5, -44, 0.5, -134), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3)
script.Parent.Frame.E:TweenPosition(UDim2.new(0.5, -44, 0.5, -134), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3)
wait(0.35)
script.Parent.Frame.C:TweenPosition(UDim2.new(0.5, -44, 0.5, -44), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3)
script.Parent.Frame.D:TweenPosition(UDim2.new(0.5, -44, 0.5, 46), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3)
script.Parent.Frame.E:TweenPosition(UDim2.new(0.5, -44, 0.5, 46), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3)
wait(0.35)
script.Parent.Frame.E:TweenPosition(UDim2.new(0.5, -134, 0.5, 46), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3)
wait(1)

for i = 1, 30 do
    for _, child in pairs(script.Parent.Frame:GetChildren()) do
        child.BackgroundTransparency = 1 - i / 60
    end

    script.Parent.IN.TextTransparency = 1 - i / 30
    script.Parent.SPARE.TextTransparency = 1 - i / 30
    wait(0.01)
end

wait(1.5)
v1 = true
