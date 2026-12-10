-- Path: ReplicatedStorage.Game.SceneKit.SceneName
local v_u_1 = table.freeze({
	8203,
	8204,
	8205,
	8288,
	65279,
	8289,
	8290,
	8291
})
local v2 = table.freeze
local v3 = {}
local v4 = {}
for v5, v6 in v_u_1 do
	v3[v5] = utf8.char(v6)
end
local v_u_7 = v2(v3)
function v4.Random(p8, p9) -- name: Random
	-- upvalues: (copy) v_u_7
	local v10 = table.create(p9)
	for v11 = 1, p9 do
		local v12 = v_u_7
		local v13 = p8(1, #v_u_7 + 0.999)
		v10[v11] = v12[math.floor(v13)]
	end
	return table.concat(v10)
end
function v4.FromSeed(p14, p15) -- name: FromSeed
	-- upvalues: (copy) v_u_7
	local v16 = 7
	for v17 = 1, #p14 do
		v16 = (v16 * 31 + string.byte(p14, v17)) % 2147483647
	end
	local v18 = v16 == 0 and 1 or v16
	local v19 = table.create(p15)
	for v20 = 1, p15 do
		v18 = v18 * 48271 % 2147483647
		v19[v20] = v_u_7[v18 // 7 % #v_u_7 + 1]
	end
	return table.concat(v19)
end
function v4.ServerSeed(p21) -- name: ServerSeed
	return p21:match("^[0%-]*$") and "studio" or p21
end
function v4.IsHidden(p22) -- name: IsHidden
	-- upvalues: (copy) v_u_1
	for _, v23 in utf8.codes(p22) do
		if table.find(v_u_1, v23) then
			continue
		end
		return false
	end
	return #p22 > 0
end
return table.freeze(v4)