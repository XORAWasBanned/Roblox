-- Path: ReplicatedStorage.Game.Client.Runtime.GuiWatch
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
return table.freeze({
	["new"] = function(p_u_2) -- name: new
		-- upvalues: (copy) v_u_1
		local v3 = v_u_1.new()
		local v_u_4 = p_u_2.shared.OwnGuis
		local v5 = p_u_2.clock()
		local v_u_6 = {}
		for _, v7 in p_u_2.gui:GetChildren() do
			v_u_6[v7] = v5
		end
		v3.Add(p_u_2.gui.ChildAdded:Connect(function(p8)
			-- upvalues: (copy) v_u_6, (copy) p_u_2
			v_u_6[p8] = p_u_2.clock()
		end))
		v3.Add(p_u_2.gui.ChildRemoved:Connect(function(p9)
			-- upvalues: (copy) v_u_6
			v_u_6[p9] = nil
		end))
		v3.Add(function()
			-- upvalues: (copy) v_u_6
			local v10 = v_u_6
			table.clear(v10)
		end)
		return table.freeze({
			["Check"] = function() -- name: Check
				-- upvalues: (copy) p_u_2, (copy) v_u_6, (copy) v_u_4
				local v11 = p_u_2.clock()
				local v12 = {}
				for _, v13 in p_u_2.gui:GetChildren() do
					if v_u_6[v13] ~= nil then
						continue
					end
					v_u_6[v13] = v11
				end
				for v14 in v_u_6 do
					if v14.Parent == p_u_2.gui then
						continue
					end
					v_u_6[v14] = nil
				end
				for v15, v16 in v_u_6 do
					if v11 - v16 < v_u_4.Settle or not v15:IsA("LayerCollector") then
						continue
					end
					local v17 = v15.Name
					if (table.find(v_u_4.Ours, v17) ~= nil or table.find(v_u_4.Roblox, v17) ~= nil) and true or p_u_2.starter:FindFirstChild(v17) ~= nil or table.find(v12, v15.Name) ~= nil then
						continue
					end
					local v18 = v15.Name
					table.insert(v12, v18)
				end
				if #v12 == 0 then
					return nil, nil
				end
				table.sort(v12)
				while #v12 > v_u_4.Max do
					table.remove(v12)
				end
				return "UnknownGui", table.concat(v12, ", ")
			end,
			["Destroy"] = v3.Destroy
		})
	end
})