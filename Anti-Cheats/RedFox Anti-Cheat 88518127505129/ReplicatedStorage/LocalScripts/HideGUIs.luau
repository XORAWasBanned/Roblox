-- Path: ReplicatedStorage.HDAdminHDClient.StarterKit.HDAdminInterface.LocalScripts.HideGUIs
-- https://lua.expert

local t1 = {
    Notices = true
}
local ParentParent = script.Parent.Parent

for _, child in pairs(ParentParent:GetChildren()) do
    if child:IsA("Frame") then
        if t1[child.Name] then
            child.Visible = true
        else
            child.Visible = false
        end
    elseif child:IsA("Folder") then
        for _, child in pairs(child:GetChildren()) do
            if child:IsA("Frame") then
                child.Visible = false
            end
        end
    end
end
