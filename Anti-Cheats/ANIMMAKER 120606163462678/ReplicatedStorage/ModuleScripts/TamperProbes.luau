-- Path: ReplicatedStorage.Game.Client.Runtime.TamperProbes
local v_u_1 = require("@game/ReplicatedStorage/Game/Codec/InjectRules")
return table.freeze({
	["Hooked"] = function(p2, p3) -- name: Hooked
		local v4 = {}
		for v5, v6 in p2 do
			local v7, v8 = pcall(p3, v6, "s")
			if not v7 or v8 == "[C]" then
				continue
			end
			table.insert(v4, v5)
		end
		table.sort(v4)
		return v4
	end,
	["Stacked"] = function(p9, p_u_10) -- name: Stacked
		-- upvalues: (copy) v_u_1
		local v11 = {}
		for v12, v13 in p9 do
			local v14, v15 = pcall(p_u_10, v13, "s")
			local v_u_16 = {}
			local v_u_17 = ""
			local function v22(p18)
				-- upvalues: (ref) v_u_17, (copy) p_u_10, (copy) v_u_16
				v_u_17 = tostring(p18)
				for v19 = 2, 12 do
					local v20 = p_u_10(v19, "s")
					if v20 == nil then
						break
					end
					local v21 = v_u_16
					table.insert(v21, v20)
				end
				return p18
			end
			if xpcall(v13, v22) or (not v14 or not v_u_1.Positioned(v_u_17) and v_u_1.Engine(v_u_16, v15)) then
				continue
			end
			table.insert(v11, v12)
		end
		table.sort(v11)
		return v11
	end,
	["Behaves"] = function(p_u_23) -- name: Behaves
		local v24 = {}
		local v30, v31 = pcall(function()
			-- upvalues: (copy) p_u_23
			local v25 = {}
			local v26 = {}
			local v27 = p_u_23.setmetatable(v25, v26)
			local v28 = rawequal(v27, v25)
			if v28 then
				local v29 = p_u_23.getmetatable(v25)
				v28 = rawequal(v29, v26)
			end
			return v28
		end)
		if not (v30 and v31) then
			table.insert(v24, "setmetatable")
		end
		local v32 = false
		local v33 = false
		for _, v34 in { "C stack overflow", "lf probe" } do
			local v35, v36 = p_u_23.pcall(error, v34, 0)
			v32 = v32 or (v35 ~= false and true or v36 ~= v34)
			local v38, v39 = p_u_23.xpcall(error, function(p37)
				return p37
			end, v34, 0)
			v33 = v33 or (v38 ~= false and true or v39 ~= v34)
		end
		if v32 then
			table.insert(v24, "pcall")
		end
		if v33 then
			table.insert(v24, "xpcall")
		end
		return v24
	end,
	["Refuses"] = function(p40) -- name: Refuses
		local v41 = {}
		for v42, v43 in p40 do
			if not pcall(v43) then
				continue
			end
			table.insert(v41, v42)
		end
		table.sort(v41)
		return v41
	end,
	["Plain"] = function(p44) -- name: Plain
		local v45 = {}
		for v46, v47 in p44 do
			local v48, v49 = pcall(v47)
			if not v48 or type(v49) == "table" and (getmetatable(v49) == nil and rawlen(v49) == #v49) then
				continue
			end
			table.insert(v45, v46)
		end
		table.sort(v45)
		return v45
	end,
	["Verbatim"] = function(p50, p51) -- name: Verbatim
		local v52 = {}
		for v53, v54 in p50 do
			local v55, v56 = pcall(v54, p51)
			if not v55 then
				local v57 = tostring(v56)
				local v58 = #p51
				if string.sub(v57, 1, v58) == p51 then
					continue
				end
			end
			table.insert(v52, v53)
		end
		table.sort(v52)
		return v52
	end
})