-- Path: ReplicatedStorage.Game.Client.Runtime.ExecStrings
local v_u_1 = require("./ExecBuild")
return table.freeze({
	["new"] = function(p_u_2) -- name: new
		-- upvalues: (copy) v_u_1
		local v_u_3 = p_u_2.shared.ExecStrings
		local v_u_4 = true
		local v_u_5 = nil
		local v_u_6 = {}
		local v_u_7 = v_u_1.Prepare(v_u_1.Bytes(v_u_3.Reversed))
		local v_u_8 = 0
		local function v_u_18() -- name: toTick
			-- upvalues: (copy) p_u_2, (ref) v_u_8
			local v9 = p_u_2.kb()
			local v10 = 0
			while p_u_2.kb() == v9 and v10 < 400 do
				v_u_8 = v_u_8 + 1
				local v11 = v_u_8
				local v12 = v11 % 64 + 192
				local v13 = v11 // 64
				local v14 = v13 % 128 + 128
				local v15 = v13 // 128
				local v16 = v15 % 128 + 128
				local v17 = v15 // 128 % 32 + 128
				string.char(v17, v16, v14, v12)
				v10 = v10 + 1
			end
			return v10, p_u_2.kb() == v9 + 1
		end
		local function v_u_32(p19, p20, p21) -- name: cost
			-- upvalues: (copy) v_u_18, (copy) p_u_2, (ref) v_u_1
			local v22 = #p19.bytes
			local v23 = table.create(v22)
			v_u_18()
			local v24 = p_u_2.kb()
			local v25 = v24
			local v26 = false
			for v27 = 1, #p19.bytes do
				v23[v27] = v_u_1.Make(p20, p19, v27)
				local v28 = p_u_2.kb()
				v26 = v28 < v24 and true or v26
				v24 = v28
			end
			local v29 = p_u_2.kb()
			local v30, v31 = v_u_18()
			if v31 and (not v26 and v29 >= v25) then
				return (v29 + 1 - v25) * 1024 - v30 * p21, v23
			else
				return nil, v23
			end
		end
		local function v_u_36() -- name: settle
			-- upvalues: (copy) p_u_2, (ref) v_u_4, (copy) v_u_3
			for _ = 1, 2 do
				local v33 = setmetatable({}, {
					["__mode"] = "v"
				})
				v33[1] = {}
				local v34 = p_u_2.clock()
				local v35 = p_u_2.churn
				while v_u_4 and (v33[1] ~= nil and p_u_2.clock() - v34 < v_u_3.Settle) do
					if v35 then
						v35()
						p_u_2.wait(0)
					else
						p_u_2.wait(0.2)
					end
				end
			end
		end
		local function v_u_44() -- name: control
			-- upvalues: (copy) v_u_7, (ref) v_u_1
			local v37 = #v_u_7.bytes
			local v38 = table.create(v37)
			for v39, v40 in v_u_7.bytes do
				local v41 = #v40
				local v42 = table.create(v41)
				for v43 = 1, #v40 do
					v42[v43] = math.random(97, 122)
				end
				v38[v39] = v42
			end
			return v_u_1.Prepare(v38)
		end
		local function v_u_64() -- name: round
			-- upvalues: (ref) v_u_1, (copy) v_u_18, (copy) v_u_32, (copy) v_u_7, (copy) v_u_3, (copy) v_u_44
			local v45 = v_u_1.Swapped()
			if v_u_1.MeterOff() then
				table.insert(v45, "heap meter")
			end
			v_u_18()
			local v46 = 0
			local v47 = 0
			for _ = 1, 8 do
				local v48, v49 = v_u_18()
				if not v49 then
					continue
				end
				v46 = v46 + v48
				v47 = v47 + 1
			end
			if v47 < 4 then
				return nil, v45
			end
			local v50 = 1024 / (v46 / v47)
			local v51 = math.random(1, v_u_1.Ways)
			local v52, v53 = v_u_32(v_u_7, v51, v50)
			if v_u_1.Lies(v53, v_u_7) > 0 then
				local v54 = ("builder %* lied"):format(v51)
				table.insert(v45, v54)
			end
			if v52 == nil then
				return nil, v45
			end
			for _ = 1, v_u_3.Tries do
				local v55 = v_u_44()
				local v56 = v_u_44()
				local v57, v58 = v_u_32(v55, v51, v50)
				local v59, v60 = v_u_32(v56, v51, v50)
				if v_u_1.Lies(v58, v55) + v_u_1.Lies(v60, v56) > 0 then
					local v61 = ("builder %* lied"):format(v51)
					table.insert(v45, v61)
					return nil, v45
				end
				if not v57 or (not v59 or math.min(v57, v59) < v_u_3.MinBytes) then
					continue
				end
				local v62 = (v57 + v59) / 2
				local v63 = v57 - v59
				if math.abs(v63) > v_u_3.Agree * v62 then
					continue
				end
				return math.max(v52, 0) / v62, v45
			end
			return nil, v45
		end
		p_u_2.spawn(function()
			-- upvalues: (copy) p_u_2, (copy) v_u_3, (ref) v_u_4, (ref) v_u_5, (copy) v_u_36, (copy) v_u_64, (ref) v_u_6
			p_u_2.wait(v_u_3.Start)
			local v65 = true
			local v66 = 0
			while v_u_4 and v_u_5 == nil do
				if not v65 then
					v_u_36()
				end
				v65 = false
				if not v_u_4 then
					return
				end
				local v67 = v_u_64
				local v68, v69, v70 = pcall(v67)
				if v68 then
					if v69 then
						local v71 = v_u_6
						table.insert(v71, v69)
						if #v_u_6 > 6 then
							table.remove(v_u_6, 1)
						end
					end
					v66 = #v70 <= 0 and 0 or v66 + 1
					if v_u_5 == nil and v_u_3.Need <= v66 then
						v_u_5 = {
							["kind"] = "ExecHook",
							["note"] = nil,
							["note"] = table.concat(v70, ", ")
						}
					end
				end
				p_u_2.wait(v_u_3.Every)
			end
		end)
		local v74 = {
			["Take"] = function() -- name: Take
				-- upvalues: (ref) v_u_6
				local v72 = v_u_6
				v_u_6 = {}
				return v72
			end,
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_5
				local v73 = v_u_5
				if v73 then
					return v73.kind, v73.note
				else
					return nil, nil
				end
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_4
				v_u_4 = false
			end
		}
		return table.freeze(v74)
	end
})