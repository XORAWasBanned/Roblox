-- Path: ReplicatedStorage.Game.Client.Routine.RoutineRead
local v_u_1 = require("@game/ReplicatedStorage/Game/Config/RoutineConfig")
local v_u_2 = require("@game/ReplicatedStorage/Game/Codec/RoutineFormat")
local v3 = {}
local v_u_4 = v_u_2.At
local v_u_5 = v_u_2.Caps
local v_u_6 = v_u_2.Width
local v_u_7 = v_u_2.ByName.CallN
local v_u_8 = v_u_2.ByName.Ret
local v_u_9 = v_u_2.ByName.If
local function v_u_114(p10, p11, p12) -- name: parse
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_5, (copy) v_u_2, (copy) v_u_6, (copy) v_u_8, (copy) v_u_7, (copy) v_u_9
	local v13 = buffer.len(p10)
	if v13 < v_u_4.Size or v_u_1.MaxBytes < v13 then
		error("size", 0)
	end
	local v14 = 0
	local v15 = v14
	local v16 = buffer.readu16(p10, v15)
	v14 = v14 + 2
	if v16 ~= p11 then
		error("mark", 0)
	end
	local v17 = v14
	local v18 = buffer.readu8(p10, v17)
	v14 = v14 + 1
	if v18 ~= v_u_1.Version then
		error("version", 0)
	end
	local v19 = v14
	local v20 = buffer.readu8(p10, v19)
	v14 = v14 + 1
	local v21 = v14
	local v22 = buffer.readu8(p10, v21)
	v14 = v14 + 1
	local v23 = v14
	local v24 = buffer.readu8(p10, v23)
	v14 = v14 + 1
	local v25 = v14
	local v26 = buffer.readu16(p10, v25)
	v14 = v14 + 2
	local v27 = v14
	local v28 = buffer.readu16(p10, v27)
	v14 = v14 + 2
	local v29 = v14
	local v30 = buffer.readu16(p10, v29)
	v14 = v14 + 2
	local v31 = v14
	local v32 = buffer.readu8(p10, v31)
	v14 = v14 + 1
	local v33 = v14
	local v34 = buffer.readu8(p10, v33)
	v14 = v14 + 1
	local v35
	if v20 <= v_u_5.Regs and (v22 <= v_u_5.Keeps and v24 <= v_u_5.Props) then
		v35 = v26 <= v_u_5.Consts
	else
		v35 = false
	end
	if not v35 then
		error("caps", 0)
	end
	local v36
	if v28 >= 1 and (v28 <= v_u_5.Blocks and v30 <= v_u_5.Steps) then
		v36 = v32 <= v_u_5.Entries
	else
		v36 = false
	end
	if not v36 then
		error("caps", 0)
	end
	local v37 = v14
	local v38 = {}
	local v39 = {}
	for _ = 1, v34 do
		local v40 = buffer.readu8(p10, v37)
		v14 = v37 + 1
		local v41 = v14
		local v42 = buffer.readu8(p10, v41)
		v14 = v14 + 1
		local v43 = v14
		local v44 = buffer.readu8(p10, v43)
		v14 = v14 + 1
		local v45 = v_u_2.ById[v40]
		local v46
		if v45 == nil or (v42 == 0 or v38[v42] ~= nil) then
			v46 = false
		else
			v46 = not v39[v40]
		end
		if not v46 then
			error("moves", 0)
		end
		local v47 = v_u_2.Orders
		local v48 = #v45.sig
		if v44 >= #v47[math.min(3, v48)] then
			error("moves", 0)
		end
		v38[v42] = {
			["id"] = v40,
			["order"] = v44
		}
		v39[v40] = true
		v37 = v14
	end
	local v49 = table.create(v24)
	for v50 = 1, v24 do
		local v51 = buffer.readu8(p10, v37)
		v14 = v37 + 1
		v49[v50] = v51
		local v52
		if v49[v50] >= 1 then
			v52 = v49[v50] <= #v_u_2.Props
		else
			v52 = false
		end
		if v52 then
			v37 = v14
		else
			error("props", 0)
			v37 = v14
		end
	end
	local v53 = {}
	for v54 = 1, 4 do
		local v55 = buffer.readu8(p10, v37)
		v14 = v37 + 1
		if v53[v55] ~= nil then
			error("tags", 0)
		end
		v53[v55] = v54
		v37 = v14
	end
	local v56 = table.create(v26)
	for v57 = 1, v26 do
		local v58 = buffer.readu8(p10, v37)
		v14 = v37 + 1
		local v59 = v53[v58]
		if v59 == v_u_2.Tags.Number then
			local v60 = v14
			v56[v57] = buffer.readf64(p10, v60)
			v14 = v14 + 8
			v37 = v14
		elseif v59 == v_u_2.Tags.String then
			local v61 = v14
			local v62 = buffer.readu16(p10, v61)
			v14 = v14 + 2
			if v62 > v_u_5.Text then
				error("text", 0)
			end
			v56[v57] = buffer.readstring(p10, v14, v62)
			v14 = v14 + v62
			v37 = v14
		else
			if v59 == nil then
				error("tags", 0)
			end
			v56[v57] = v59 == v_u_2.Tags.True
			v37 = v14
		end
	end
	local v63 = table.create(v28, 0)
	local v64 = table.create(v32)
	local v65 = {}
	for v66 = 1, v32 do
		local v67 = buffer.readu8(p10, v37)
		v14 = v37 + 1
		local v68 = v14
		local v69 = buffer.readu16(p10, v68)
		v14 = v14 + 2
		local v70 = v14
		local v71 = buffer.readu8(p10, v70)
		v14 = v14 + 1
		local v72 = v67 >= 1 and v67 <= v_u_5.Entries and not v65[v67]
		if v72 then
			if v69 >= 1 then
				v72 = v69 <= v28
			else
				v72 = false
			end
		end
		if not v72 then
			error("entry", 0)
		end
		if v71 > v_u_5.Inputs then
			error("entry", 0)
		end
		local v73 = table.create(v71)
		v37 = v14
		for v74 = 1, v71 do
			local v75 = buffer.readu8(p10, v37)
			v14 = v37 + 1
			v73[v74] = v75
			local v76
			if v73[v74] >= 1 then
				v76 = v73[v74] <= v20
			else
				v76 = false
			end
			if v76 then
				v37 = v14
			else
				error("entry", 0)
				v37 = v14
			end
		end
		local v77 = v63[v69] + 1
		v65[v67] = true
		v63[v69] = v77
		v64[v66] = {
			["slot"] = v67,
			["block"] = v69,
			["inputs"] = v73
		}
	end
	local v78 = table.create(v28)
	local v79 = 1
	for v80 = 1, v28 do
		local v81 = buffer.readu16(p10, v37)
		v14 = v37 + 2
		local v82 = v14
		local v83 = buffer.readu16(p10, v82)
		v14 = v14 + 2
		if v81 ~= v79 and v83 ~= 0 then
			error("blocks", 0)
		end
		v79 = v79 + v83
		v78[v80] = v83
		v37 = v14
	end
	if v79 - 1 ~= v30 then
		error("blocks", 0)
	end
	local v84 = table.create(v28)
	local v85 = table.create(5, 0)
	local v86 = 0
	for v87 = 1, v28 do
		local v88 = v78[v87]
		local v89 = table.create(v88)
		local v90 = v78[v87] * 3
		local v91 = table.create(v90)
		for v92 = 1, v78[v87] do
			local v93 = buffer.readu8(p10, v37)
			v14 = v37 + 1
			local v94 = v38[v93]
			if v94 == nil then
				error("step", 0)
			end
			local v95 = v_u_2.ById[v94.id].sig
			local v96 = #v95
			local v97 = math.min(3, v96)
			local v98 = v_u_2.Orders[v97][v94.order + 1]
			v37 = v14
			for v99 = 1, #v95 do
				local v100
				if v99 <= v97 then
					v100 = v98[v99]
				else
					v100 = v99
				end
				local v101
				if v_u_6[string.sub(v95, v100, v100)] == 2 then
					v101 = buffer.readu16(p10, v37)
					v14 = v37 + 2
					v37 = v14
				else
					v101 = buffer.readu8(p10, v37)
					v14 = v37 + 1
					v37 = v14
				end
				v85[v100] = v101
			end
			for v102 = 1, #v95 do
				local v103 = string.sub(v95, v102, v102)
				local v104 = v85[v102]
				if v103 == "r" then
					local v105
					if v104 >= 1 and v104 <= v20 then
						v105 = true
					elseif v104 == 0 and v94.id == v_u_8 then
						v105 = v102 == 2
					else
						v105 = false
					end
					if v105 then
						continue
					end
					error("reg", 0)
				elseif v103 == "k" then
					local v106
					if v104 >= 1 then
						v106 = v104 <= v26
					else
						v106 = false
					end
					if v106 then
						continue
					end
					error("const", 0)
				elseif v103 == "h" then
					local v107
					if v104 >= 1 then
						v107 = v104 <= v24
					else
						v107 = false
					end
					if v107 then
						continue
					end
					error("prop", 0)
				elseif v103 == "s" then
					local v108
					if v104 >= 1 then
						v108 = v104 <= v22
					else
						v108 = false
					end
					if v108 then
						continue
					end
					error("keep", 0)
				elseif v103 == "i" then
					local v109
					if v94.id == v_u_7 then
						if v104 <= v_u_5.Spread then
							v109 = v85[3] + v104 - 1 <= v20
						else
							v109 = false
						end
					else
						v109 = v104 <= v_u_5.Turn
					end
					if v109 then
						continue
					end
					error("num", 0)
				else
					if v103 ~= "b" or v104 == 0 and (v94.id == v_u_9 and v102 == 3) then
						continue
					end
					local v110
					if v87 < v104 then
						v110 = v104 <= v28
					else
						v110 = false
					end
					if not v110 then
						error("block", 0)
					end
					v63[v104] = v63[v104] + 1
				end
			end
			v89[v92] = v94.id
			for v111 = 1, #v95 do
				local v112 = v85[v111]
				table.insert(v91, v112)
			end
			v86 = v86 + 1
			if not p12 or v86 % v_u_1.Every ~= 0 then
				break
			end
			p12()
		end
		v84[v87] = {
			["ids"] = v89,
			["ops"] = v91
		}
	end
	if v37 ~= v13 then
		error("tail", 0)
	end
	for v113 = 1, v28 do
		if v63[v113] == 1 then
			continue
		end
		error("tree", 0)
	end
	return {
		["regs"] = v20,
		["keeps"] = v22,
		["props"] = v49,
		["consts"] = v56,
		["entries"] = v64,
		["blocks"] = v84
	}
end
function v3.Steps(p115) -- name: Steps
	-- upvalues: (copy) v_u_2
	local v116 = 0
	local v117 = {}
	for v118, v119 in p115.ids do
		local v120 = #v_u_2.ById[v119].sig
		v117[v118] = {
			["id"] = v119,
			["o"] = table.move(p115.ops, v116 + 1, v116 + v120, 1, (table.create(v120)))
		}
		v116 = v116 + v120
	end
	return v117
end
function v3.Read(p121, p122, p123) -- name: Read
	-- upvalues: (copy) v_u_114
	local v124 = v_u_114
	local v125, v126 = pcall(v124, p121, p122, p123)
	if v125 then
		return v126, nil
	else
		local v127 = nil
		if type(v126) == "string" and #v126 <= 12 then
			return v127, v126
		else
			return v127, "short"
		end
	end
end
return table.freeze(v3)