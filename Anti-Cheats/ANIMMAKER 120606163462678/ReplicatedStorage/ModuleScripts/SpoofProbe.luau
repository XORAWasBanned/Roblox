-- Path: ReplicatedStorage.Game.Client.Runtime.SpoofProbe
local v1 = {}
local v_u_2 = {
	["WalkSpeed"] = 23.5,
	["JumpPower"] = 41.25,
	["HipHeight"] = 2.75,
	["JumpHeight"] = 5.5
}
local v_u_3 = {
	["Transparency"] = 0.375,
	["CanCollide"] = false,
	["Size"] = Vector3.new(3.5, 1.25, 2.75)
}
function v1.Lies(p4) -- name: Lies
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v5 = {}
	for v6, v7 in {
		["Humanoid"] = v_u_2,
		["Part"] = v_u_3
	} do
		local v8, v_u_9 = pcall(p4, v6)
		if not v8 then
			continue
		end
		for v_u_10, v_u_11 in v7 do
			local v12, v13 = pcall(function()
				-- upvalues: (copy) v_u_9, (copy) v_u_10, (copy) v_u_11
				v_u_9[v_u_10] = v_u_11
				return v_u_9[v_u_10]
			end)
			if not v12 then
				continue
			end
			local v14
			if type(v13) == "number" and type(v_u_11) == "number" then
				local v15 = v13 - v_u_11
				v14 = math.abs(v15) < 0.001
			elseif typeof(v13) == "Vector3" and typeof(v_u_11) == "Vector3" then
				v14 = (v13 - v_u_11).Magnitude < 0.001
			else
				v14 = v13 == v_u_11
			end
			if v14 then
				continue
			end
			local v16 = ("%*.%*"):format(v6, v_u_10)
			table.insert(v5, v16)
		end
		pcall(function()
			-- upvalues: (copy) v_u_9
			v_u_9:Destroy()
		end)
	end
	table.sort(v5)
	return v5
end
return table.freeze(v1)