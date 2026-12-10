-- Path: ReplicatedStorage.Game.Client.Runtime.ExecGlobals
return table.freeze({
	["Leaked"] = function(p_u_1, p2) -- name: Leaked
		local v3 = {}
		for _, v_u_4 in p2 do
			local v5, v6 = pcall(function()
				-- upvalues: (copy) p_u_1, (copy) v_u_4
				return p_u_1[v_u_4]
			end)
			if not v5 or v6 == nil then
				continue
			end
			table.insert(v3, v_u_4)
		end
		return v3
	end,
	["Members"] = function(p_u_7, p8) -- name: Members
		local v9 = {}
		for _, v_u_10 in p8 do
			local v11, v12 = pcall(function()
				-- upvalues: (copy) p_u_7, (copy) v_u_10
				return p_u_7[v_u_10]
			end)
			if not v11 or type(v12) ~= "function" then
				continue
			end
			local v13 = ("game.%*"):format(v_u_10)
			table.insert(v9, v13)
		end
		return v9
	end,
	["Answers"] = function(p14) -- name: Answers
		local v15 = {}
		local v16 = {}
		for v17, v18 in p14 do
			local v19 = v18.namecall
			local v20, v21 = pcall(v19)
			local v22 = v18.dot
			local v23, v24 = pcall(v22)
			if v20 or v23 then
				local v25 = ("game:%*"):format(v17)
				table.insert(v15, v25)
			else
				if tostring(v21) == tostring(v24) then
					continue
				end
				table.insert(v16, v17)
			end
		end
		table.sort(v15)
		table.sort(v16)
		return v15, v16
	end
})