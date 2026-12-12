-- Path: ReplicatedStorage.Game.SceneKit.ClockLink
local v_u_1 = require("./SceneName")
local v_u_3 = {
	["Seed"] = "lf-clock",
	["Length"] = 12,
	["Name"] = function(p2) -- name: Name
		-- upvalues: (copy) v_u_1, (copy) v_u_3
		return v_u_1.FromSeed(v_u_1.ServerSeed(p2) .. v_u_3.Seed, v_u_3.Length)
	end
}
return table.freeze(v_u_3)