-- Path: ReplicatedStorage.IYAdminOld
-- https://lua.expert

return {
    grantesp = function(p1) -- grantesp | line: 3
        local v1 = game.Players:FindFirstChild(p1)

        if v1 then
            script:WaitForChild("LocalScript"):Clone().Parent = v1:WaitForChild("PlayerScripts")
        end
    end
}
