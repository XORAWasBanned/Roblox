-- Path: Players.TheRealX_ORA.PlayerScripts.NetClock
local v_u_1 = game:GetService("ReplicatedStorage"):WaitForChild(require("@game/ReplicatedStorage/Game/SceneKit/ClockLink").Name(game.JobId), 1000000000)
if v_u_1:IsA("RemoteEvent") then
	v_u_1.OnClientEvent:Connect(function(p2)
		-- upvalues: (copy) v_u_1
		if type(p2) == "string" and #p2 <= 64 then
			v_u_1:FireServer(p2)
		end
	end)
end