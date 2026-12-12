-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Actors.ac1.h3
local v1 = game:GetService("ReplicatedFirst"):WaitForChild("Sideeye_ReplicatedFirst", 30)
if v1 then
	local v2 = v1:WaitForChild("Modules", 30)
	local v3 = v1:WaitForChild("Shared", 30)
	local v_u_4 = v1:WaitForChild("gk2", 30)
	local v5 = script:GetActor()
	if v2 and (v3 and (v_u_4 and v5)) then
		local v_u_6 = require(v3:WaitForChild("u5", 30))
		local v_u_7 = require(v2:WaitForChild("l2", 30))
		local v_u_8 = nil
		local v_u_9 = false
		v5:BindToMessageParallel("scan", function(p_u_10, p_u_11, p12, p13)
			-- upvalues: (ref) v_u_8, (copy) v_u_6, (copy) v_u_4, (ref) v_u_9, (copy) v_u_7
			if type(p13) == "table" then
				v_u_8 = p13
			end
			local v14 = v_u_6.mix(tonumber(p12) or 0, p_u_10, v_u_6.SALT.DONE)
			local v15 = v_u_8
			if type(v15) == "table" then
				if v_u_9 then
					task.synchronize()
					v_u_4:Fire(v_u_6.DONE, p_u_10, v14, "busy")
				else
					v_u_9 = true
					local v_u_16 = {}
					local function v18()
						-- upvalues: (copy) p_u_10, (ref) v_u_7, (copy) v_u_16, (ref) v_u_8, (copy) p_u_11
						if p_u_10 == 1 then
							v_u_7.scanGui(v_u_16, v_u_8)
							task.synchronize()
							v_u_7.scanCache(v_u_16, v_u_8)
							return
						elseif p_u_10 == 2 then
							task.synchronize()
							v_u_7.unified(v_u_7.playerGuiRoots(), v_u_16, v_u_8, p_u_11)
						elseif p_u_10 == 3 then
							local v17 = v_u_7.deepRoots()
							task.synchronize()
							v_u_7.unified(v17, v_u_16, v_u_8, p_u_11)
						end
					end
					pcall(v18)
					task.synchronize()
					for _, v19 in ipairs(v_u_16) do
						v_u_4:Fire(v19[1], v19[2], v19[3], v19[4])
					end
					v_u_9 = false
					v_u_4:Fire(v_u_6.DONE, p_u_10, v14)
				end
			else
				task.synchronize()
				v_u_4:Fire(v_u_6.DONE, p_u_10, v14, "nocfg")
				return
			end
		end)
	end
else
	return
end