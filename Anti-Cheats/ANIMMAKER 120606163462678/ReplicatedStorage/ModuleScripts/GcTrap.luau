-- Path: ReplicatedStorage.Game.Client.Runtime.GcTrap
local v_u_63 = {
	["Print"] = function(p1, p2) -- name: Print
		local v3, v4, v5, v6, v7 = pcall(p1, p2, "sla")
		return not v3 and "?" or ("%*:%*:%*:%*"):format(v4, v5, v6, v7)
	end,
	["Entry"] = function(p8, p9, p10, p11) -- name: Entry
		-- upvalues: (copy) v_u_63
		if type(p8) ~= "table" or not p11(p8) then
			return nil
		end
		local v12 = {}
		for v13, v14 in next, p8 do
			if type(v14) ~= "function" then
				continue
			end
			v12[v13] = {
				["fn"] = v14,
				["print"] = v_u_63.Print(p10, v14)
			}
		end
		return {
			["t"] = p8,
			["name"] = p9,
			["mt"] = getmetatable(p8),
			["fields"] = v12
		}
	end,
	["Diff"] = function(p15, p16, p17) -- name: Diff
		-- upvalues: (copy) v_u_63
		if not p17(p15.t) then
			return ("%* unfrozen"):format(p15.name)
		end
		local v18 = p15.t
		local v19 = getmetatable(v18)
		local v20 = p15.mt
		if not rawequal(v19, v20) then
			return ("%* metatable changed"):format(p15.name)
		end
		for v21, v22 in p15.fields do
			local v23 = p15.t
			if rawget(v23, v21) ~= v22.fn then
				return ("%*.%* swapped"):format(p15.name, (tostring(v21)))
			end
			local v24 = v_u_63.Print(p16, v22.fn)
			if v24 == v22.print then
				continue
			end
			return ("%*.%* rewritten (%*)"):format(p15.name, tostring(v21), v24)
		end
		for v25, v26 in next, p15.t do
			if type(v26) ~= "function" or p15.fields[v25] ~= nil then
				continue
			end
			return ("%*.%* added"):format(p15.name, (tostring(v25)))
		end
		return nil
	end,
	["Bait"] = function(p_u_27, p_u_28) -- name: Bait
		local v_u_29 = newproxy(true)
		local v30 = getmetatable(v_u_29)
		function v30.__tostring()
			-- upvalues: (copy) p_u_28
			p_u_28("lure tostring")
			return "AntiCheat"
		end
		function v30.__index()
			-- upvalues: (copy) p_u_28
			p_u_28("lure index")
			return nil
		end
		function v30.__len()
			-- upvalues: (copy) p_u_28
			p_u_28("lure length")
			return 0
		end
		return table.freeze({
			["Enabled"] = true,
			["Check"] = nil,
			["Kick"] = nil,
			["Check"] = function(p31) -- name: Check
				-- upvalues: (copy) p_u_27, (copy) v_u_29
				if type(p31) == "number" then
					local v32 = p_u_27
					return bit32.bxor(p31, v32)
				elseif p31 == "AntiCheat" or (p31 == "SensorSilent" or p31 == "Heartbeat") then
					return v_u_29
				else
					return v_u_29
				end
			end,
			["Kick"] = function(p33) -- name: Kick
				-- upvalues: (copy) v_u_29
				if p33 == "FireServer" or p33 == "Kick" then
					return v_u_29
				else
					return v_u_29
				end
			end
		})
	end,
	["new"] = function(p_u_34) -- name: new
		-- upvalues: (copy) v_u_63
		local v_u_35 = p_u_34.shared.GcTrap
		local v_u_36 = true
		local v_u_37 = nil
		local v_u_38 = nil
		local v_u_39 = {}
		local v_u_40 = p_u_34.clock()
		local function v45(p41, p42) -- name: guard
			-- upvalues: (ref) v_u_63, (copy) p_u_34, (copy) v_u_39
			local v43 = v_u_63.Entry(p41, p42, p_u_34.info, p_u_34.isfrozen)
			if v43 then
				local v44 = v_u_39
				table.insert(v44, v43)
			end
		end
		local v_u_46 = p_u_34.random(1, 1073741824)
		local v_u_48 = v_u_63.Bait(v_u_46, function(p47)
			-- upvalues: (ref) v_u_38
			v_u_38 = v_u_38 or p47
		end)
		local v49 = v_u_63.Entry(v_u_48, "bait", p_u_34.info, p_u_34.isfrozen)
		if v49 then
			table.insert(v_u_39, v49)
		end
		local function v_u_57() -- name: round
			-- upvalues: (copy) v_u_39, (ref) v_u_63, (copy) p_u_34, (ref) v_u_37, (copy) v_u_48, (copy) v_u_46
			for _, v50 in v_u_39 do
				local v51 = v_u_63.Diff(v50, p_u_34.info, p_u_34.isfrozen)
				if not v51 then
					continue
				end
				v_u_37 = v_u_37 or v51
				return
			end
			local v52 = p_u_34.random(1, 1073741824)
			local v53 = v_u_48.Check
			local v54, v55 = pcall(v53, v52)
			if v54 then
				local v56 = v_u_46
				if v55 ~= bit32.bxor(v52, v56) or v_u_48.Enabled ~= true then
					v_u_37 = v_u_37 or "bait answered wrong"
				end
			else
				v_u_37 = v_u_37 or "bait answered wrong"
				return
			end
		end
		local v_u_59 = p_u_34.spawn(function()
			-- upvalues: (ref) v_u_36, (copy) v_u_57, (ref) v_u_40, (copy) p_u_34, (copy) v_u_35
			while v_u_36 do
				local v58 = v_u_57
				pcall(v58)
				v_u_40 = p_u_34.clock()
				p_u_34.wait(v_u_35.Every)
			end
		end)
		local v60 = {
			["Guard"] = v45,
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_36, (copy) p_u_34, (copy) v_u_59, (ref) v_u_37, (ref) v_u_40, (copy) v_u_35, (ref) v_u_38
				if v_u_36 and p_u_34.status(v_u_59) == "dead" then
					v_u_37 = v_u_37 or "watch thread killed"
				end
				if v_u_37 then
					return "GcTrap", v_u_37
				else
					if v_u_36 and p_u_34.clock() - v_u_40 > v_u_35.Stall then
						v_u_38 = v_u_38 or "watch stalled while beats ran"
					end
					if v_u_38 then
						return "GcPeek", v_u_38
					else
						return nil, nil
					end
				end
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_36
				v_u_36 = false
			end
		}
		local v61 = table.freeze(v60)
		local v62 = v_u_63.Entry(v61, "GcTrap", p_u_34.info, p_u_34.isfrozen)
		if v62 then
			table.insert(v_u_39, v62)
		end
		return v61
	end
}
return table.freeze(v_u_63)