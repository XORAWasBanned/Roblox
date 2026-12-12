-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.TextChatUtility
-- https://lua.expert

local t1 = {
    gamesToVerifyTextChatServiceUpdates = {}
}

task.defer(function() -- line: 8
    local RunService = game:GetService("RunService")

    game:GetService("TextChatService"):WaitForChild("TextChannels"):WaitForChild("RBXGeneral", 10)

    if RunService:IsServer() then
    end
end)

function t1.verifyCanUpdate() -- line: 28
    -- upvalues: t1 (copy)
    local gamesToVerifyTextChatServiceUpdates = t1.gamesToVerifyTextChatServiceUpdates

    return not table.find(gamesToVerifyTextChatServiceUpdates, game.GameId)
end

return t1
