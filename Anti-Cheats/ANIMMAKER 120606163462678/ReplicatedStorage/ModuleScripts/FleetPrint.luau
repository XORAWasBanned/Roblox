-- Path: ReplicatedStorage.Game.Client.Runtime.FleetPrint
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
return table.freeze({
	["new"] = function(p_u_1) -- name: new
		local v_u_2 = p_u_1.shared.Fleet
		local v_u_3 = p_u_1.clock()
		local v_u_4 = (-1 / 0)
		local v_u_5 = (1 / 0)
		local v9 = {
			["Take"] = function() -- name: Take
				-- upvalues: (copy) p_u_1, (copy) v_u_3, (copy) v_u_2, (ref) v_u_5, (ref) v_u_4
				local v6 = p_u_1.clock()
				if v6 - v_u_3 < v_u_2.Settle or p_u_1.busy() then
					return nil
				end
				local v7 = v_u_5
				local v8 = p_u_1.heap
				v_u_5 = math.min(v7, v8())
				if v6 - v_u_4 < v_u_2.Every then
					return nil
				end
				v_u_4 = v6
				return {
					v_u_5,
					p_u_1.hidden(),
					p_u_1.assets(),
					p_u_1.touch() and 1 or 0
				}
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_4
				v_u_4 = (1 / 0)
			end
		}
		return table.freeze(v9)
	end
})