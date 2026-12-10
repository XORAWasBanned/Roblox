-- Path: ReplicatedStorage.HDAdminHDClient.StarterKit.HDAdminInterface.MainFrame.Pages.Boost.Buy.Banner.Buttons.Unlock.UIStroke.UIGradient.LocalScript
-- https://lua.expert

local Parent = script.Parent

while true do
    Parent.Rotation += 1

    if Parent.Rotation == 180 then
        Parent.Rotation = -180
    end

    task.wait(0.005)
end
