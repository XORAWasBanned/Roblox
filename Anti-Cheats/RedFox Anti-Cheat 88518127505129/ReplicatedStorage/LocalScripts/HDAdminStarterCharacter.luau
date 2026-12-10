-- Path: ReplicatedStorage.HDAdminHDClient.StarterKit.HDAdminStarterCharacter
-- https://lua.expert

local Main = require(game:GetService("ReplicatedStorage"):WaitForChild("HDAdminSetup", 999)):GetMain()

Main.humanoidRigType = (Main.player.Character or Main.player.CharacterAdded:Wait()):WaitForChild("Humanoid").RigType
wait(1)

for v1, _ in pairs(Main.commandSpeeds) do
    if Main.commandsActive[v1] then
        Main.commandsActive[v1] = nil
        Main:GetModule("cf"):ActivateClientCommand(v1)
    end
end
