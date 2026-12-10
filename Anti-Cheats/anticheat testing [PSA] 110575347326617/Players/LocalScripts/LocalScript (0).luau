-- Path: 솖襎죌쬆냎궈쾲.IIIllllllIIllllllllI.PlayerGui.gccounter.TextLabel.LocalScript
-- https://lua.expert

local Parent = script.Parent

if Parent == nil then
    return
end

local function udc() -- line: 5
    -- upvalues: Parent (copy)
    Parent.Parent:FindFirstChildOfClass("TextLabel").Text = gcinfo() .. "\n" .. tick() .. "\n" .. os.clock()
end

task.spawn(function() -- line: 8
    -- upvalues: Parent (copy)
    while task.wait() do
        Parent.Parent:FindFirstChildOfClass("TextLabel").Text = gcinfo() .. "\n" .. tick() .. "\n" .. os.clock()
    end
end)
