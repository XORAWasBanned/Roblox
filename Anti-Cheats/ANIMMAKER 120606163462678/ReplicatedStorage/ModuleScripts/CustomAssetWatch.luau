-- Path: ReplicatedStorage.Game.Client.Runtime.CustomAssetWatch
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_68 = {
	["Match"] = function(p1, p2) -- name: Match
		return string.find(p1, "^rbxasset://" .. string.rep("%x", p2) .. "/") ~= nil
	end,
	["AssetId"] = function(p3) -- name: AssetId
		return string.match(p3, "^rbxassetid://(%d+)$") or string.match(string.lower(p3), "[?&]id=(%d+)")
	end,
	["new"] = function(p_u_4) -- name: new
		-- upvalues: (copy) v_u_68
		local v_u_5 = p_u_4.shared.CustomAssets
		local v_u_6 = nil
		local v_u_7 = true
		local v_u_8 = p_u_4.clock or os.clock
		local v_u_9 = false
		local v_u_10 = (-1 / 0)
		local v_u_11 = false
		local v_u_12 = {}
		local v_u_13 = {}
		local v_u_14 = nil
		local v_u_15 = nil
		local v_u_16 = 0
		local v_u_17 = nil
		local v_u_18 = 0
		local v_u_19 = 0
		local function v_u_25(p20) -- name: see
			-- upvalues: (ref) v_u_18, (ref) v_u_17, (ref) v_u_6, (ref) v_u_14, (ref) v_u_15, (ref) v_u_68, (copy) v_u_5, (copy) p_u_4, (copy) v_u_13, (copy) v_u_12
			v_u_18 = v_u_18 + 1
			if p20 == v_u_17 then
				v_u_17 = nil
				return
			elseif v_u_6 == nil and v_u_14 == nil and v_u_15 == nil and type(p20) == "string" then
				if v_u_68.Match(p20, v_u_5.Folder) then
					v_u_6 = p20
				else
					local v21 = v_u_68.AssetId(p20)
					local v22
					if v21 then
						v22 = p_u_4.shared.CheatAssets.Ids[v21]
					else
						v22 = v21
					end
					if not v21 or (not v22 or v_u_13[v21]) then
						return
					end
					v_u_13[v21] = true
					local v23 = v_u_12[v22] or {}
					v_u_12[v22] = v23
					table.insert(v23, v21)
					if #v23 < v_u_5.Icons then
						return
					end
					v_u_14 = v22
				end
				if p_u_4.urgent then
					local v24 = p_u_4.urgent
					pcall(v24)
				end
			end
		end
		local function v_u_42(p26) -- name: scan
			-- upvalues: (ref) v_u_6, (ref) v_u_14, (ref) v_u_15, (ref) v_u_9, (copy) v_u_8, (ref) v_u_18, (copy) p_u_4, (ref) v_u_17, (copy) v_u_25, (ref) v_u_16, (copy) v_u_5, (ref) v_u_10, (ref) v_u_19
			if v_u_6 == nil and v_u_14 == nil and v_u_15 == nil then
				v_u_9 = true
				local v27 = v_u_8()
				v_u_18 = 0
				local v28 = nil
				local v29 = p_u_4.canary
				local v30
				if v29 then
					local v31, v32
					v31, v32, v30 = pcall(v29)
					if v31 and type(v32) == "string" then
						v_u_17 = v32
					else
						v30 = v28
					end
				else
					v30 = v28
				end
				local v33 = v_u_17
				local v34 = p_u_4.preload
				local v35 = v_u_25
				local v36 = pcall(v34, v35)
				if v30 then
					pcall(v30)
				end
				if v33 and (v36 and v_u_18 > 0) then
					v_u_16 = v_u_17 == nil and 0 or v_u_16 + 1
					if v_u_16 >= v_u_5.Misses then
						v_u_15 = ("the walk never listed its canary (%* walks in a row)"):format(v_u_16)
					end
				end
				v_u_17 = nil
				local v37 = v_u_8()
				local v38 = v_u_18
				v_u_9 = false
				v_u_10 = v37
				v_u_19 = v38
				if p_u_4.report then
					local v39 = p_u_4.report
					local v40 = (v_u_10 - v27) * 1000
					local v41 = ("[AC owner] asset scan (%*) %* ms"):format(p26 or "call", (math.floor(v40))) .. (((v_u_6 ~= nil or v_u_14 ~= nil) and true or v_u_15 ~= nil) and " | FOUND" or "")
					pcall(v39, v41)
				end
			end
		end
		local v_u_43 = {}
		local function v_u_51(p44) -- name: jumped
			-- upvalues: (copy) p_u_4, (copy) v_u_43, (copy) v_u_5
			local v45 = p_u_4.count
			if not v45 then
				return false
			end
			local v46, v47 = pcall(v45)
			if not v46 or type(v47) ~= "number" then
				return false
			end
			local v48 = v47
			for v49 = #v_u_43, 1, -1 do
				if p44 - v_u_43[v49].at > v_u_5.Window then
					table.remove(v_u_43, v49)
				else
					if v_u_43[v49].n >= v47 then
						continue
					end
					v47 = v_u_43[v49].n
				end
			end
			local v50 = v_u_43
			table.insert(v50, {
				["at"] = p44,
				["n"] = v48
			})
			return v48 - v47 >= v_u_5.Trigger
		end
		local function v_u_59(p52) -- name: run
			-- upvalues: (copy) v_u_8, (copy) v_u_5, (ref) v_u_7, (ref) v_u_6, (ref) v_u_14, (ref) v_u_15, (copy) p_u_4, (copy) v_u_51, (ref) v_u_11, (copy) v_u_43, (copy) v_u_42
			local v53 = v_u_8() + v_u_5.First - v_u_5.Every
			local v54 = nil
			while v_u_7 and (v_u_6 == nil and v_u_14 == nil and v_u_15 == nil) do
				local v55 = v_u_8()
				local v56
				if p_u_4.idle == nil then
					v56 = false
				else
					v56 = p_u_4.idle()
				end
				local v57 = v_u_51(v55)
				if (v57 or v_u_11) and (v54 == nil or v55 - v54 >= v_u_5.Gap) then
					v_u_11 = false
					local v58 = v_u_43
					table.clear(v58)
					v_u_42(v57 and "jump" or "sign")
					v54 = v55
					v55 = v53
				elseif v56 and v55 - v53 >= v_u_5.Every or v55 - v53 >= v_u_5.Alive then
					v_u_42(v56 and "idle" or "alive")
				else
					v55 = v53
				end
				p52(v_u_5.Poll)
				v53 = v55
			end
		end
		local v60 = p_u_4.spawn
		local v_u_61 = p_u_4.wait
		if v60 and v_u_61 then
			v60(function()
				-- upvalues: (copy) v_u_59, (copy) v_u_61
				v_u_59(v_u_61)
			end)
		end
		local v67 = {
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_6, (ref) v_u_14, (copy) v_u_12, (ref) v_u_15
				local v62 = v_u_6
				local v63 = v_u_14
				if v62 then
					return "CustomAsset", v62
				elseif v63 then
					local v64 = table.concat
					local v65 = v_u_12[v63]
					local v66 = #v_u_12[v63]
					return "HiddenIcon", ("%* %*"):format(v63, (v64(v65, " ", 1, (math.min(v66, 3)))))
				elseif v_u_15 then
					return "PreloadSpoof", v_u_15
				else
					return nil, nil
				end
			end,
			["Scan"] = function() -- name: Scan
				-- upvalues: (copy) v_u_42
				v_u_42()
			end,
			["Suspect"] = function() -- name: Suspect
				-- upvalues: (ref) v_u_11
				v_u_11 = true
			end,
			["Busy"] = function() -- name: Busy
				-- upvalues: (ref) v_u_9, (copy) v_u_8, (ref) v_u_10, (copy) v_u_5
				return v_u_9 or v_u_8() - v_u_10 < v_u_5.Quiet
			end,
			["Walked"] = function() -- name: Walked
				-- upvalues: (ref) v_u_19
				return v_u_19
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_7
				v_u_7 = false
			end
		}
		return table.freeze(v67)
	end
}
return table.freeze(v_u_68)