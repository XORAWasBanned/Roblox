-- Path: ReplicatedStorage.Game.Client.Runtime.ModuleCache
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
return table.freeze({
	["new"] = function(p_u_1) -- name: new
		local v_u_2 = p_u_1.shared.ModuleCheck
		return table.freeze({
			["Check"] = function() -- name: Check
				-- upvalues: (copy) p_u_1, (copy) v_u_2
				local v3 = p_u_1.find()
				if v3 and v3:GetAttribute(v_u_2.Attribute) == true then
					return "ModuleCheck", ("required %*"):format(v_u_2.Name)
				else
					return nil, nil
				end
			end,
			["Destroy"] = function() -- name: Destroy end
		})
	end
})