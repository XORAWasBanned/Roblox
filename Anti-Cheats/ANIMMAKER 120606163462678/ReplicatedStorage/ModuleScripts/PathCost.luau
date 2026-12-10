-- Path: ReplicatedStorage.Game.Client.Runtime.PathCost
local v_u_1 = {}
local function v_u_7(p2) -- name: base
	local v3 = math.abs
	local v4 = math.floor
	local v5 = 0
	for v6 = 1, p2 do
		v5 = v5 + (v3(v6) + v4(v6 * 0.5))
	end
	return v5
end
function v_u_1.Ratio(p8, p9, p10, p11) -- name: Ratio
	-- upvalues: (copy) v_u_7
	local v12 = (1 / 0)
	for _ = 1, p9 do
		local v13 = p10()
		local v14 = 0
		for v15 = 1, p8 do
			local v16 = math.abs(v15)
			local v17 = v15 * 0.5
			v14 = v14 + (v16 + math.floor(v17))
		end
		local v18 = p10() - v13
		local v19 = p10()
		v_u_7(p8)
		local v20 = p10() - v19
		if v20 > 0 then
			local v21 = v18 / v20
			v12 = math.min(v12, v21)
		end
		p11()
	end
	return v12
end
function v_u_1.new(p_u_22) -- name: new
	-- upvalues: (copy) v_u_1
	local v_u_23 = p_u_22.shared.PathCost
	local v_u_24 = true
	local v_u_25 = {}
	p_u_22.spawn(function()
		-- upvalues: (copy) p_u_22, (copy) v_u_23, (ref) v_u_24, (ref) v_u_25, (ref) v_u_1
		p_u_22.wait(v_u_23.Start)
		while v_u_24 do
			local v26 = v_u_25
			local v27 = v_u_1.Ratio
			local v28 = v_u_23.N
			local v29 = v_u_23.Rounds
			local v30 = p_u_22.clock
			local function v31()
				-- upvalues: (ref) p_u_22
				p_u_22.wait(0)
			end
			table.insert(v26, v27(v28, v29, v30, v31))
			if #v_u_25 > 3 then
				table.remove(v_u_25, 1)
			end
			p_u_22.wait(v_u_23.Every)
		end
	end)
	local v33 = {
		["Take"] = function() -- name: Take
			-- upvalues: (ref) v_u_25
			local v32 = v_u_25
			v_u_25 = {}
			return v32
		end,
		["Check"] = function() -- name: Check
			return nil, nil
		end,
		["Destroy"] = function() -- name: Destroy
			-- upvalues: (ref) v_u_24
			v_u_24 = false
		end
	}
	return table.freeze(v33)
end
return table.freeze(v_u_1)