-- Path: ReplicatedStorage.Game.Client.Runtime.ExecBuild
local v1 = {
	["Ways"] = 5
}
local v_u_2 = string.reverse
local v_u_3 = string.char
local v_u_4 = string.sub
local v_u_5 = string.byte
local v_u_6 = table.concat
local v_u_7 = table.unpack
local v_u_8 = buffer.readstring
local v_u_9 = buffer.writeu8
local v_u_10 = buffer.create
local v_u_11 = collectgarbage
local v_u_12 = debug.info
local v_u_13 = {
	["string.reverse"] = v_u_2,
	["string.char"] = v_u_3,
	["string.sub"] = v_u_4,
	["string.byte"] = v_u_5,
	["table.concat"] = v_u_6,
	["table.unpack"] = v_u_7,
	["buffer.readstring"] = v_u_8,
	["buffer.writeu8"] = v_u_9,
	["buffer.create"] = v_u_10,
	["collectgarbage"] = v_u_11,
	["gcinfo"] = gcinfo
}
function v1.Bytes(p14) -- name: Bytes
	-- upvalues: (copy) v_u_5
	local v15 = #p14
	local v16 = table.create(v15)
	for v17, v18 in p14 do
		local v19 = #v18
		local v20 = table.create(v19)
		for v21 = 1, v19 do
			v20[v21] = v_u_5(v18, v19 + 1 - v21)
		end
		v16[v17] = v20
	end
	return v16
end
function v1.Prepare(p22) -- name: Prepare
	-- upvalues: (copy) v_u_10, (copy) v_u_3, (copy) v_u_9, (copy) v_u_7, (copy) v_u_8
	local v23 = 0
	local v24 = 1
	for _, v25 in p22 do
		v23 = v23 + #v25
		local v26 = #v25
		v24 = math.max(v24, v26)
	end
	local v27 = v_u_10((math.max(v23, 1)))
	local v28 = #p22
	local v29 = table.create(v28)
	local v30 = #p22
	local v31 = table.create(v30)
	local v32 = #p22
	local v33 = table.create(v32)
	local v34 = 0
	for v35, v36 in p22 do
		local v37 = #v36
		local v38 = table.create(v37)
		local v39 = table.create(v37)
		for v40 = 1, v37 do
			v38[v40] = v36[v37 + 1 - v40]
			v39[v40] = v_u_3(v36[v40])
			v_u_9(v27, v34 + v40 - 1, v36[v40])
		end
		local v41 = v_u_3(v_u_7(v38))
		local v42 = v34 + 1
		v29[v35] = v41
		v31[v35] = v39
		v33[v35] = v42
		v34 = v34 + v37
	end
	return {
		["bytes"] = p22,
		["reversed"] = v29,
		["chars"] = v31,
		["blob"] = v_u_8(v27, 0, v23),
		["starts"] = v33,
		["buf"] = v_u_10(v24)
	}
end
function v1.Make(p43, p44, p45) -- name: Make
	-- upvalues: (copy) v_u_2, (copy) v_u_7, (copy) v_u_3, (copy) v_u_9, (copy) v_u_8, (copy) v_u_6, (copy) v_u_4
	local v46 = p44.bytes[p45]
	if p43 == 1 then
		return v_u_2(p44.reversed[p45])
	elseif p43 == 2 then
		return v_u_3(v_u_7(v46))
	elseif p43 == 3 then
		local v47 = p44.buf
		for v48 = 1, #v46 do
			v_u_9(v47, v48 - 1, v46[v48])
		end
		return v_u_8(v47, 0, #v46)
	else
		if p43 == 4 then
			return v_u_6(p44.chars[p45])
		end
		local v49 = p44.starts[p45]
		return v_u_4(p44.blob, v49, v49 + #v46 - 1)
	end
end
function v1.Lies(p50, p51) -- name: Lies
	-- upvalues: (copy) v_u_5
	local v52 = 0
	for v53, v54 in p51.bytes do
		local v55 = p50[v53]
		local v56 = type(v55) ~= "string" and true or #v55 ~= #v54
		if not v56 then
			for v57 = 1, #v54 do
				if v_u_5(v55, v57) == v54[v57] then
					continue
				end
				v56 = true
			end
		end
		if not v56 then
			continue
		end
		v52 = v52 + 1
	end
	return v52
end
function v1.Swapped() -- name: Swapped
	-- upvalues: (copy) v_u_12, (copy) v_u_13
	local v58 = {}
	for v59, v60 in {
		["string.reverse"] = string.reverse,
		["string.char"] = string.char,
		["string.sub"] = string.sub,
		["string.byte"] = string.byte,
		["table.concat"] = table.concat,
		["table.unpack"] = table.unpack,
		["buffer.readstring"] = buffer.readstring,
		["buffer.writeu8"] = buffer.writeu8,
		["buffer.create"] = buffer.create,
		["collectgarbage"] = collectgarbage,
		["gcinfo"] = gcinfo
	} do
		local v61 = v_u_12
		local v62, v63 = pcall(v61, v60, "s")
		local v64 = v_u_13[v59]
		if rawequal(v60, v64) and (not v62 or v63 == "[C]") then
			continue
		end
		table.insert(v58, v59)
	end
	table.sort(v58)
	return v58
end
function v1.MeterOff() -- name: MeterOff
	-- upvalues: (copy) v_u_11
	local v65 = v_u_11("count")
	local v66 = math.floor(v65)
	local v67 = gcinfo()
	local v68 = v_u_11("count")
	local v69 = math.floor(v68)
	return v67 < v66 - 1 and true or v69 + 1 < v67
end
return table.freeze(v1)