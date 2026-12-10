-- Path: ReplicatedStorage.Game.Client.Runtime.InjectErrors
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
local v_u_2 = require("@game/ReplicatedStorage/Game/Codec/InjectRules")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_3 = require("@game/ReplicatedStorage/Game/Codec/TamperRules")
return table.freeze({
	["new"] = function(p_u_4) -- name: new
		-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3
		local v5 = v_u_1.new()
		local v_u_6 = nil
		local v_u_7 = false
		v5.Add(p_u_4.errors:Connect(function(p8, p9, p10)
			-- upvalues: (ref) v_u_6, (copy) p_u_4, (ref) v_u_2, (ref) v_u_3, (ref) v_u_7
			if not v_u_6 then
				local v11
				if p_u_4.kind(p10) == "Instance" then
					v11 = p10:IsDescendantOf(p_u_4.root)
				else
					v11 = false
				end
				if v_u_2.Foreign(v11, tostring(p9), p_u_4.shared) then
					v_u_6 = v_u_3.Clean(tostring(p8), p_u_4.shared)
					v_u_7 = string.match(tostring(p9), "%S") == nil
					if p_u_4.urgent then
						local v12 = p_u_4.urgent
						pcall(v12)
					end
				end
			end
		end))
		return table.freeze({
			["Take"] = function() -- name: Take
				-- upvalues: (ref) v_u_6, (ref) v_u_7
				local v13 = v_u_6
				local v14 = v_u_7
				v_u_6 = nil
				v_u_7 = false
				return v13, v14
			end,
			["Destroy"] = v5.Destroy
		})
	end
})