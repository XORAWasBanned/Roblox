-- Path: ReplicatedStorage.Game.Client.Runtime.LeaveWipe
return table.freeze({
	["new"] = function(p_u_1) -- name: new
		local v_u_2 = false
		local function v_u_8() -- name: wipe
			-- upvalues: (ref) v_u_2, (copy) p_u_1
			if v_u_2 then
				return
			else
				v_u_2 = true
				local v3 = p_u_1.clearTerrain
				pcall(v3)
				local v4 = p_u_1.targets
				local v5, v6 = pcall(v4)
				if v5 then
					for _, v_u_7 in v6 do
						pcall(function()
							-- upvalues: (copy) v_u_7
							v_u_7:Destroy()
						end)
					end
				end
			end
		end
		p_u_1.removed:Connect(function(p_u_9)
			-- upvalues: (copy) v_u_8
			local v10, v11 = pcall(function()
				-- upvalues: (copy) p_u_9
				return p_u_9.ClassName
			end)
			if v10 and v11 == "ClientReplicator" then
				v_u_8()
			end
		end)
		local v12 = {
			["Wiped"] = function() -- name: Wiped
				-- upvalues: (ref) v_u_2
				return v_u_2
			end,
			["Wipe"] = v_u_8
		}
		return table.freeze(v12)
	end,
	["Children"] = function(p13, p14) -- name: Children
		local v15 = {}
		for _, v16 in p13 do
			for _, v17 in v16:GetChildren() do
				if p14[v17] then
					continue
				end
				table.insert(v15, v17)
			end
		end
		return v15
	end
})