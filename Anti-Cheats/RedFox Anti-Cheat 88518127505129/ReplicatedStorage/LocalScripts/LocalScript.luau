-- Path: ReplicatedStorage.HDAdminHDClient.StarterKit.HDAdminInterface.MainFrame.Pages.About.Soon.Info.LinkFrame.TextBox.LocalScript
-- https://lua.expert

local PolicyService = game:GetService("PolicyService")
local LocalPlayer = game:GetService("Players").LocalPlayer

local function v1() -- line: 4
    -- upvalues: PolicyService (copy), LocalPlayer (copy)
    return PolicyService:GetPolicyInfoForPlayerAsync(LocalPlayer)
end

local ok, result = pcall(v1)

if not (ok and result) then
    return
end

local AllowedExternalLinkReferences = result.AllowedExternalLinkReferences
local t1 = {
    "X",
    "Discord",
    "YouTube"
}
local n1 = 0

for _, v2 in pairs(AllowedExternalLinkReferences) do
    if table.find(t1, v2) then
        n1 += 1
    end
end

if n1 < #t1 then
    script.Parent.Text = "See HD Admin's description (in Marketplace) for updates"
end
