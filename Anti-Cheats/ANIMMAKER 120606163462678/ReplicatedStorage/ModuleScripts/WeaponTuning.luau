-- Path: ReplicatedStorage.Game.Config.WeaponTuning
local v_u_1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Game"):WaitForChild("Client"):WaitForChild("Runtime"):WaitForChild("Elevated"))
v_u_1.Guard("WeaponTuning.load")
local v_u_2 = { "PlayerScripts.WeaponTuningUser" }
local v_u_3 = {}
local v_u_4 = {
	["Rifle"] = {
		["Damage"] = 34,
		["FireRate"] = 11,
		["Recoil"] = 1.2,
		["Spread"] = 0.8,
		["MagSize"] = 30
	},
	["Pistol"] = {
		["Damage"] = 22,
		["FireRate"] = 6,
		["Recoil"] = 0.7,
		["Spread"] = 1.1,
		["MagSize"] = 15
	}
}
return {
	["Get"] = function(p5) -- name: Get
		-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_4
		v_u_1.Guard("WeaponTuning.Get", v_u_2)
		return v_u_4[p5]
	end,
	["GetRecoil"] = function(p6) -- name: GetRecoil
		-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_4
		v_u_1.Guard("WeaponTuning.GetRecoil", v_u_2)
		local v7 = v_u_4[p6]
		return not v7 and 1 or v7.Recoil
	end,
	["SetRecoil"] = function(p8, p9) -- name: SetRecoil
		-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_4
		v_u_1.Guard("WeaponTuning.SetRecoil", v_u_3)
		local v10 = v_u_4[p8]
		if v10 then
			v10.Recoil = p9
		end
	end
}