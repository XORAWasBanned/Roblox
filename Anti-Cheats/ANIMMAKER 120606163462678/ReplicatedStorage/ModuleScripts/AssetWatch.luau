-- Path: ReplicatedStorage.Game.Client.Runtime.AssetWatch
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v1 = {}
local function v_u_10(p2, p3, p4) -- name: names
	local v5 = {}
	for _, v6 in p2 do
		local v7 = ("%* %*"):format(p3[v6], v6)
		table.insert(v5, v7)
	end
	table.sort(v5)
	local v8 = table.concat
	local v9 = #v5
	return v8(v5, ", ", 1, (math.min(v9, p4)))
end
function v1.new(p_u_11) -- name: new
	-- upvalues: (copy) v_u_10
	local v_u_12 = p_u_11.shared.CheatAssets
	local v_u_13 = {}
	local v_u_14 = {}
	for v15 in v_u_12.Ids do
		if p_u_11.status(v15) ~= "Success" then
			continue
		end
		v_u_13[v15] = true
		table.insert(v_u_14, v15)
	end
	local v_u_16 = {}
	if p_u_11.changed and p_u_11.urgent then
		local v_u_17 = p_u_11.urgent
		for v18 in v_u_12.Ids do
			if v_u_13[v18] then
				continue
			end
			local v19 = p_u_11.changed
			local v20, v21 = pcall(v19, v18)
			if not v20 or typeof(v21) ~= "RBXScriptSignal" then
				continue
			end
			table.insert(v_u_16, v21:Connect(function(p22)
				-- upvalues: (copy) v_u_17
				if typeof(p22) == "EnumItem" and p22.Name == "Success" then
					local v23 = v_u_17
					pcall(v23)
				end
			end))
		end
	end
	local v28 = {
		["Check"] = function() -- name: Check
			-- upvalues: (copy) v_u_12, (copy) v_u_13, (copy) p_u_11, (ref) v_u_10, (copy) v_u_14
			local v24 = {}
			for v25 in v_u_12.Ids do
				if v_u_13[v25] or p_u_11.status(v25) ~= "Success" then
					continue
				end
				table.insert(v24, v25)
			end
			if #v24 > 0 then
				return "CheatAsset", v_u_10(v24, v_u_12.Ids, v_u_12.Max)
			elseif #v_u_14 > 0 then
				return "CheatAssetEarly", v_u_10(v_u_14, v_u_12.Ids, v_u_12.Max)
			else
				return nil, nil
			end
		end,
		["Destroy"] = function() -- name: Destroy
			-- upvalues: (copy) v_u_16
			for _, v26 in v_u_16 do
				v26:Disconnect()
			end
			local v27 = v_u_16
			table.clear(v27)
		end
	}
	return table.freeze(v28)
end
return table.freeze(v1)