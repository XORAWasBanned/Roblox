-- Path: ReplicatedStorage.Game.Client.Runtime.HiddenCount
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
return table.freeze({
	["new"] = function(p_u_2) -- name: new
		-- upvalues: (copy) v_u_1
		local v_u_3 = p_u_2.shared.Hidden
		local v_u_4 = v_u_3.Stay
		local v5 = v_u_1.new()
		local v_u_6 = p_u_2.seen()
		local v_u_7 = p_u_2.clock()
		local v_u_8 = {}
		local v_u_9 = 0
		local v_u_10 = 0
		local v_u_11 = nil
		v5.Add(p_u_2.added:Connect(function()
			-- upvalues: (ref) v_u_6
			v_u_6 = v_u_6 + 1
		end))
		v5.Add(p_u_2.removing:Connect(function()
			-- upvalues: (ref) v_u_6
			v_u_6 = v_u_6 - 1
		end))
		local function v_u_15(p12) -- name: floor
			-- upvalues: (copy) v_u_8, (copy) v_u_3
			local v13 = nil
			for v14 = #v_u_8, 1, -1 do
				if p12 - v_u_8[v14].at > v_u_3.Window then
					table.remove(v_u_8, v14)
				else
					if v13 ~= nil and v_u_8[v14].hidden >= v13 then
						continue
					end
					v13 = v_u_8[v14].hidden
				end
			end
			return v13
		end
		return table.freeze({
			["Check"] = function() -- name: Check
				-- upvalues: (copy) p_u_2, (ref) v_u_10, (ref) v_u_6, (ref) v_u_9, (ref) v_u_11, (copy) v_u_7, (copy) v_u_3, (copy) v_u_15, (copy) v_u_8, (copy) v_u_4
				local v16 = p_u_2.clock()
				v_u_10 = p_u_2.total() - v_u_6
				if p_u_2.paused() then
					v_u_9 = 0
					v_u_11 = nil
					return nil, nil
				end
				if v16 - v_u_7 < v_u_3.Settle then
					return nil, nil
				end
				local v17 = v_u_15(v16)
				local v18 = v_u_8
				local v19 = {
					["at"] = v16,
					["hidden"] = v_u_10
				}
				table.insert(v18, v19)
				if v17 == nil then
					return nil, nil
				end
				local v20 = v_u_10 - v17
				local v21, v22
				if v20 < v_u_4.Rise then
					v_u_11 = nil
					v21 = nil
					v22 = nil
				else
					v_u_11 = v_u_11 or v16
					local v23 = v16 - v_u_11
					if v23 < v_u_4.For then
						v21 = nil
						v22 = nil
					else
						local v24 = v20 / 100
						v22 = ("+%* hidden for %* s"):format(math.floor(v24) * 100, (math.floor(v23)))
						v21 = "HiddenStay"
					end
				end
				if v21 then
					return v21, v22
				end
				v_u_9 = v_u_3.Jump > v20 and 0 or v_u_9 + 1
				if v_u_9 < v_u_3.Hold then
					return nil, nil
				end
				local v25 = v20 / 100
				return "HiddenJump", ("+%* hidden"):format(math.floor(v25) * 100)
			end,
			["Last"] = function() -- name: Last
				-- upvalues: (ref) v_u_10
				return v_u_10
			end,
			["Destroy"] = v5.Destroy
		})
	end
})