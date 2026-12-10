-- Path: ReplicatedStorage.Game.Client.Runtime.OutputWatch
local v_u_1 = require("@game/ReplicatedStorage/Game/Codec/InjectRules")
local v_u_2 = require("@game/ReplicatedStorage/Modules/Janitor")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_49 = {
	["Banner"] = function(p3, p4, p5) -- name: Banner
		local v6 = string.lower(p3)
		for _, v7 in p5 or {} do
			local v8 = #v7
			if string.sub(v6, 1, v8) ~= v7 then
				continue
			end
			return nil
		end
		for _, v9 in p4 do
			if not string.find(v6, v9, 1, true) then
				continue
			end
			return v9
		end
		return nil
	end,
	["ForeignSource"] = function(p10, p11) -- name: ForeignSource
		-- upvalues: (copy) v_u_1
		local v12 = string.match(p10, "^(.-):%d+: ")
		if v12 == nil or v12 == "" then
			return nil
		elseif v_u_1.Foreign(false, v12 .. ".", p11) then
			return string.sub(v12, 1, 40)
		else
			return nil
		end
	end,
	["CoreYield"] = function(p13) -- name: CoreYield
		local v14 = string.match(p13, "^Infinite yield possible on \'(CoreGui%.[^:\']+)")
		if v14 then
			return string.sub(v14, 1, 60)
		else
			return nil
		end
	end,
	["new"] = function(p_u_15) -- name: new
		-- upvalues: (copy) v_u_2, (copy) v_u_49
		local v16 = v_u_2.new()
		local v_u_17 = p_u_15.shared.Output
		local v_u_18 = nil
		local v_u_19 = {}
		local v_u_20 = {}
		local v_u_21 = false
		local function v_u_39(p22, p23) -- name: read
			-- upvalues: (ref) v_u_18, (copy) p_u_15, (ref) v_u_49, (copy) v_u_17, (copy) v_u_20, (copy) v_u_19
			if type(p22) == "string" then
				if v_u_18 == nil then
					local v24 = string.lower(p22)
					if p_u_15.names then
						local v25 = p_u_15.names
						local v26, v27 = pcall(v25)
						if v26 and type(v27) == "table" then
							for _, v28 in v27 do
								local v29 = string.lower(v28)
								local v30
								if #v29 > 0 then
									v30 = string.find(v24, v29, 1, true)
								else
									v30 = nil
								end
								while v30 do
									local v31 = v30 - 1
									local v32 = string.sub(v24, 1, v31)
									local v33 = v30 + #v29
									v24 = v32 .. " " .. string.sub(v24, v33)
									v30 = string.find(v24, v29, v30, true)
								end
							end
						end
					end
					v_u_18 = v_u_49.Banner(v24, v_u_17.Banners, v_u_17.Ignore)
					if v_u_18 and p_u_15.urgent then
						local v34 = p_u_15.urgent
						pcall(v34)
					end
				end
				local v35 = v_u_49.CoreYield(p22)
				if v35 and (#v_u_20 < v_u_17.Max and not table.find(v_u_20, v35)) then
					local v36 = v_u_20
					table.insert(v36, v35)
				end
				if p_u_15.isError(p23) and #v_u_19 < v_u_17.Max then
					local v37 = v_u_49.ForeignSource(p22, p_u_15.shared)
					if v37 and not table.find(v_u_19, v37) then
						local v38 = v_u_19
						table.insert(v38, v37)
					end
				end
			end
		end
		local v_u_40 = 0
		local function v43()
			-- upvalues: (copy) p_u_15, (ref) v_u_40, (copy) v_u_39
			local v41 = p_u_15.history()
			for v42 = v_u_40 > #v41 and 1 or v_u_40 + 1, #v41 do
				v_u_39(v41[v42].message, v41[v42].messageType)
			end
			v_u_40 = #v41
		end
		pcall(v43)
		local v_u_44 = not p_u_15.clock and 0 or p_u_15.clock()
		v16.Add(p_u_15.out:Connect(v_u_39))
		return table.freeze({
			["Check"] = function() -- name: Check
				-- upvalues: (copy) p_u_15, (ref) v_u_18, (ref) v_u_44, (copy) v_u_17, (ref) v_u_40, (copy) v_u_39, (ref) v_u_21, (copy) v_u_20, (copy) v_u_19
				local v45 = p_u_15.clock
				if v45 and (v_u_18 == nil and v45() - v_u_44 >= v_u_17.HistoryEvery) then
					v_u_44 = v45()
					local function v48()
						-- upvalues: (ref) p_u_15, (ref) v_u_40, (ref) v_u_39
						local v46 = p_u_15.history()
						for v47 = v_u_40 > #v46 and 1 or v_u_40 + 1, #v46 do
							v_u_39(v46[v47].message, v46[v47].messageType)
						end
						v_u_40 = #v46
					end
					pcall(v48)
				end
				if v_u_18 then
					return "CheatOutput", ("printed \"%*\""):format(v_u_18)
				else
					v_u_21 = not v_u_21
					if #v_u_20 > 0 and (v_u_21 or #v_u_19 == 0) then
						return "CoreYield", table.concat(v_u_20, ", ")
					elseif #v_u_19 > 0 then
						return "ForeignOutput", table.concat(v_u_19, ", ")
					else
						return nil, nil
					end
				end
			end,
			["Destroy"] = v16.Destroy
		})
	end
}
return table.freeze(v_u_49)