-- Path: ReplicatedStorage.Game.Codec.TextKey
local v1 = {}
local function v_u_7(p2, p3) -- name: fnv
	for v4 = 1, #p2 do
		local v5 = string.byte
		local v6 = bit32.bxor(p3, v5(p2, v4))
		p3 = (bit32.lshift(v6, 24) + v6 * 403) % 4294967296
	end
	return p3
end
function v1.Hex16(p8) -- name: Hex16
	-- upvalues: (copy) v_u_7
	return string.format("%08x%08x", v_u_7(p8, 2166136261), (v_u_7(p8, 84696351)))
end
return table.freeze(v1)