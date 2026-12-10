-- Path: ReplicatedStorage.Game.Config.LiveSigns
local v_u_1 = {
	"Images",
	"Words",
	"Banners",
	"ExecNames",
	"ExecGlobals",
	"ExecMembers"
}
local v_u_2 = {
	["Images"] = {},
	["Words"] = {},
	["Banners"] = {},
	["ExecNames"] = {},
	["ExecGlobals"] = {},
	["ExecMembers"] = {}
}
local v_u_3 = false
function v_u_2.Fill(p4) -- name: Fill
	-- upvalues: (ref) v_u_3, (copy) v_u_1, (copy) v_u_2
	if v_u_3 or type(p4) ~= "table" then
		return false
	end
	for _, v5 in v_u_1 do
		local v6 = p4[v5]
		local v7 = v_u_2[v5]
		if type(v6) == "table" then
			for v8, v9 in v6 do
				if type(v8) == "number" then
					table.insert(v7, v9)
				else
					if type(v8) ~= "string" then
						continue
					end
					v7[v8] = v9
				end
			end
		end
		table.freeze(v7)
	end
	v_u_3 = true
	return true
end
function v_u_2.Filled() -- name: Filled
	-- upvalues: (ref) v_u_3
	return v_u_3
end
function v_u_2.Count() -- name: Count
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v10 = 0
	for _, v11 in v_u_1 do
		for _ in v_u_2[v11] do
			v10 = v10 + 1
		end
	end
	return v10
end
function v_u_2.Pack() -- name: Pack
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v12 = {}
	for _, v13 in v_u_1 do
		v12[v13] = table.clone(v_u_2[v13])
	end
	return v12
end
pcall(function()
	-- upvalues: (copy) v_u_2
	v_u_2.Fill(require("@game/ServerStorage/AntiCheat/AntiCheatLists"))
end)
return v_u_2