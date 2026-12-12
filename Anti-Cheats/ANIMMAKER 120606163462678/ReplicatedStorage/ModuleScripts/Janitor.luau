-- Path: ReplicatedStorage.Modules.Janitor
local v1 = {}
local function v_u_5(p2) -- name: clean
	local v3 = typeof(p2)
	if v3 == "RBXScriptConnection" then
		p2:Disconnect()
		return
	elseif v3 == "Instance" then
		p2:Destroy()
		return
	elseif v3 == "function" then
		p2()
		return
	elseif v3 == "thread" then
		local v4 = task.cancel
		pcall(v4, p2)
	elseif v3 == "table" then
		if p2.Destroy then
			p2.Destroy(p2)
			return
		end
		if p2.Disconnect then
			p2:Disconnect()
		end
	end
end
function v1.new() -- name: new
	-- upvalues: (copy) v_u_5
	local v_u_6 = {}
	local v_u_7 = false
	local v_u_25 = {
		["Add"] = function(p8) -- name: Add
			-- upvalues: (ref) v_u_7, (ref) v_u_5, (copy) v_u_6
			if v_u_7 then
				v_u_5(p8)
				return p8
			end
			local v9 = v_u_6
			table.insert(v9, p8)
			return p8
		end,
		["Forget"] = function(p10) -- name: Forget
			-- upvalues: (copy) v_u_6
			local v11 = table.find(v_u_6, p10)
			if v11 then
				table.remove(v_u_6, v11)
			end
		end,
		["Remove"] = function(p12) -- name: Remove
			-- upvalues: (copy) v_u_6, (ref) v_u_5
			local v13 = table.find(v_u_6, p12)
			if v13 then
				table.remove(v_u_6, v13)
			end
			v_u_5(p12)
		end,
		["Delay"] = function(p14, p_u_15) -- name: Delay
			-- upvalues: (copy) v_u_6, (copy) v_u_25
			local v_u_16 = nil
			v_u_16 = task.delay(p14, function()
				-- upvalues: (ref) v_u_16, (ref) v_u_6, (copy) p_u_15
				local v17 = v_u_16
				local v18 = table.find(v_u_6, v17)
				if v18 then
					table.remove(v_u_6, v18)
				end
				p_u_15()
			end)
			return v_u_25.Add(v_u_16)
		end,
		["Spawn"] = function(p_u_19) -- name: Spawn
			-- upvalues: (copy) v_u_6, (copy) v_u_25
			local v_u_20 = nil
			v_u_20 = task.defer(function()
				-- upvalues: (copy) p_u_19, (ref) v_u_20, (ref) v_u_6
				p_u_19()
				local v21 = v_u_20
				local v22 = table.find(v_u_6, v21)
				if v22 then
					table.remove(v_u_6, v22)
				end
			end)
			return v_u_25.Add(v_u_20)
		end,
		["Destroy"] = function() -- name: Destroy
			-- upvalues: (ref) v_u_7, (copy) v_u_6, (ref) v_u_5
			if not v_u_7 then
				v_u_7 = true
				for v23 = #v_u_6, 1, -1 do
					v_u_5(v_u_6[v23])
				end
				local v24 = v_u_6
				table.clear(v24)
			end
		end
	}
	return table.freeze(v_u_25)
end
return table.freeze(v1)