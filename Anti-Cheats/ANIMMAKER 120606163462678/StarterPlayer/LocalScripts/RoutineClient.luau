-- Path: StarterPlayer.StarterPlayerScripts.RoutineClient
local v1 = require("@game/ReplicatedStorage/Game/Config/MatchConfig")
if game.PlaceId == v1.PlaceId or game.PlaceId == 120606163462678 then
	local v2 = require("@game/ReplicatedStorage/Game/Codec/LightPrint")
	local v3 = game:GetService("Players")
	local v4 = game:GetService("ReplicatedStorage")
	local v5 = require("@game/ReplicatedStorage/Game/Config/RoutineConfig")
	local v6 = require("@game/ReplicatedStorage/Game/Client/Routine/RoutineCue")
	local v7 = require("@game/ReplicatedStorage/Game/Client/Routine/RoutineFeed")
	local v8 = require("@game/ReplicatedStorage/Game/Client/Routine/RoutineProps")
	local v9 = require("@game/ReplicatedStorage/Game/SceneKit/SceneName")
	local v10 = require("@game/ReplicatedStorage/Game/Config/TamperConfig")
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	local v11 = v3.LocalPlayer
	local v12 = v9.FromSeed(v9.ServerSeed(game.JobId) .. v10.RemoteSeed, v10.NameLength)
	local v_u_13 = v4:WaitForChild(v9.FromSeed(v12 .. v5.Seed, v5.NameLength), 1000000000)
	if v_u_13 ~= nil and v_u_13:IsA("RemoteEvent") then
		local v14 = {}
		for _, v15 in Enum.Material:GetEnumItems() do
			v14[v15.Name] = v15
		end
		local v16 = v8.List({
			["roots"] = {
				game,
				workspace,
				game:GetService("Lighting"),
				v4,
				v11,
				game:GetService("CollectionService")
			},
			["show"] = v2.Show,
			["clock"] = os.clock,
			["materials"] = v14,
			["serverNow"] = function() -- name: serverNow
				return workspace:GetServerTimeNow()
			end
		})
		local v_u_19 = v7.new({
			["send"] = function(p17) -- name: send
				-- upvalues: (copy) v_u_13
				v_u_13:FireServer(p17)
			end,
			["props"] = v16,
			["userId"] = v11.UserId,
			["place"] = v12,
			["clock"] = os.clock,
			["yield"] = function() -- name: yield
				task.wait()
			end,
			["spawn"] = function(p18) -- name: spawn
				task.spawn(p18)
			end
		})
		local v_u_21 = v6.new({
			["send"] = function(p20) -- name: send
				-- upvalues: (copy) v_u_13
				v_u_13:FireServer(p20)
			end,
			["current"] = v_u_19.Current,
			["epoch"] = v_u_19.Epoch
		})
		local v_u_23 = v_u_13.OnClientEvent:Connect(function(p22)
			-- upvalues: (copy) v_u_19, (copy) v_u_21
			v_u_19.Message(p22)
			v_u_21.Message(p22)
		end)
		v_u_19.Start()
		task.spawn(function()
			-- upvalues: (copy) v_u_19
			for _ = 1, 3 do
				task.wait(20)
				if v_u_19.Again() then
					continue
				end
				return
			end
		end)
		script.Destroying:Connect(function()
			-- upvalues: (copy) v_u_23, (copy) v_u_21, (copy) v_u_19
			v_u_23:Disconnect()
			v_u_21.Destroy()
			v_u_19.Destroy()
		end)
	end
else
	return
end