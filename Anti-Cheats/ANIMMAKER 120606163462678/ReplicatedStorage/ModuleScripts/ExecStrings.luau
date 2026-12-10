-- Path: ReplicatedStorage.AcTest.ExecStrings
local v_u_1 = require("./ExecBuild")
return table.freeze({
	["new"] = function(p_u_2) -- name: new
		-- upvalues: (copy) v_u_1
		local v_u_3 = p_u_2.shared.ExecStrings
		local v_u_4 = true
		local v_u_5 = nil
		local v_u_6 = v_u_1.Prepare(v_u_1.Bytes(v_u_3.Reversed))
		local v_u_7 = {
			["rounds"] = 0,
			["measured"] = 0,
			["err"] = 0,
			["lastErr"] = "",
			["noFill"] = 0,
			["noTick"] = 0,
			["freed"] = 0,
			["tFail"] = 0,
			["retries"] = 0,
			["disagree"] = 0,
			["small"] = 0,
			["hooks"] = ""
		}
		local v_u_8 = {}
		local v_u_9 = 0
		local function v_u_19() -- name: toTick
			-- upvalues: (copy) p_u_2, (ref) v_u_9
			local v10 = p_u_2.kb()
			local v11 = 0
			while p_u_2.kb() == v10 and v11 < 400 do
				v_u_9 = v_u_9 + 1
				local v12 = v_u_9
				local v13 = v12 % 64 + 192
				local v14 = v12 // 64
				local v15 = v14 % 128 + 128
				local v16 = v14 // 128
				local v17 = v16 % 128 + 128
				local v18 = v16 // 128 % 32 + 128
				string.char(v18, v17, v15, v13)
				v11 = v11 + 1
			end
			return v11, p_u_2.kb() == v10 + 1
		end
		local function v_u_35(p20, p21, p22) -- name: cost
			-- upvalues: (copy) v_u_19, (copy) p_u_2, (ref) v_u_1, (copy) v_u_7
			local v23 = #p20.bytes
			local v24 = table.create(v23)
			v_u_19()
			local v25 = p_u_2.kb()
			local v26 = v25
			local v27 = false
			for v28 = 1, #p20.bytes do
				v24[v28] = v_u_1.Make(p21, p20, v28)
				local v29 = p_u_2.kb()
				v27 = v29 < v25 and true or v27
				v25 = v29
			end
			local v30 = p_u_2.kb()
			local v31, v32 = v_u_19()
			if v27 then
				local v33 = v_u_7
				v33.freed = v33.freed + 1
				return nil, v24
			end
			if v32 and v30 >= v26 then
				return (v30 + 1 - v26) * 1024 - v31 * p22, v24
			end
			local v34 = v_u_7
			v34.noTick = v34.noTick + 1
			return nil, v24
		end
		local function v_u_38() -- name: settle
			-- upvalues: (copy) p_u_2, (ref) v_u_4, (copy) v_u_3
			for _ = 1, 2 do
				local v36 = setmetatable({}, {
					["__mode"] = "v"
				})
				v36[1] = {}
				local v37 = p_u_2.clock()
				while v_u_4 and (v36[1] ~= nil and p_u_2.clock() - v37 < v_u_3.Settle) do
					p_u_2.wait(0.2)
				end
			end
		end
		local function v_u_46() -- name: control
			-- upvalues: (copy) v_u_6, (ref) v_u_1
			local v39 = #v_u_6.bytes
			local v40 = table.create(v39)
			for v41, v42 in v_u_6.bytes do
				local v43 = #v42
				local v44 = table.create(v43)
				for v45 = 1, #v42 do
					v44[v45] = math.random(97, 122)
				end
				v40[v41] = v44
			end
			return v_u_1.Prepare(v40)
		end
		local function v_u_72() -- name: round
			-- upvalues: (ref) v_u_1, (copy) v_u_19, (copy) v_u_7, (copy) v_u_35, (copy) v_u_6, (copy) v_u_3, (copy) v_u_46
			local v47 = v_u_1.Swapped()
			if v_u_1.MeterOff() then
				table.insert(v47, "heap meter")
			end
			v_u_19()
			local v48 = 0
			local v49 = 0
			for _ = 1, 8 do
				local v50, v51 = v_u_19()
				if not v51 then
					continue
				end
				v48 = v48 + v50
				v49 = v49 + 1
			end
			if v49 < 4 then
				local v52 = v_u_7
				v52.noFill = v52.noFill + 1
				return nil, v47
			end
			local v53 = 1024 / (v48 / v49)
			local v54 = math.random(1, v_u_1.Ways)
			local v55, v56 = v_u_35(v_u_6, v54, v53)
			if v_u_1.Lies(v56, v_u_6) > 0 then
				local v57 = ("builder %* lied"):format(v54)
				table.insert(v47, v57)
			end
			if v55 ~= nil then
				for v58 = 1, v_u_3.Tries do
					if v58 > 1 then
						local v59 = v_u_7
						v59.retries = v59.retries + 1
					end
					local v60 = v_u_46()
					local v61 = v_u_46()
					local v62, v63 = v_u_35(v60, v54, v53)
					local v64, v65 = v_u_35(v61, v54, v53)
					if v_u_1.Lies(v63, v60) + v_u_1.Lies(v65, v61) > 0 then
						local v66 = ("builder %* lied"):format(v54)
						table.insert(v47, v66)
						return nil, v47
					end
					if not (v62 and v64) then
						continue
					end
					if math.min(v62, v64) < v_u_3.MinBytes then
						local v67 = v_u_7
						v67.small = v67.small + 1
					else
						local v68 = (v62 + v64) / 2
						local v69 = v62 - v64
						if math.abs(v69) <= v_u_3.Agree * v68 then
							return math.max(v55, 0) / v68, v47
						end
						local v70 = v_u_7
						v70.disagree = v70.disagree + 1
					end
				end
				return nil, v47
			end
			local v71 = v_u_7
			v71.tFail = v71.tFail + 1
			return nil, v47
		end
		p_u_2.spawn(function()
			-- upvalues: (copy) p_u_2, (copy) v_u_3, (ref) v_u_4, (ref) v_u_5, (copy) v_u_38, (copy) v_u_7, (copy) v_u_72, (copy) v_u_8
			p_u_2.wait(v_u_3.Start)
			local v73 = true
			local v74 = {}
			local v75 = 0
			while v_u_4 and v_u_5 == nil do
				if not v73 then
					v_u_38()
				end
				v73 = false
				if not v_u_4 then
					return
				end
				local v76 = v_u_7
				v76.rounds = v76.rounds + 1
				local v77 = v_u_72
				local v78, v79, v80 = pcall(v77)
				if not v78 then
					local v81 = v_u_7
					v81.err = v81.err + 1
					local v82 = v_u_7
					local v83 = tostring(v79)
					v82.lastErr = string.sub(v83, 1, 120)
				end
				if v78 then
					if v79 then
						local v84 = v_u_7
						v84.measured = v84.measured + 1
					end
					if #v80 > 0 then
						v_u_7.hooks = table.concat(v80, ",")
					end
					if v79 then
						local v85 = v_u_8
						local v86 = string.format
						table.insert(v85, v86("%.2f", v79))
						if #v_u_8 > v_u_3.Need + 2 then
							table.remove(v_u_8, 1)
						end
						if v79 <= v_u_3.Low then
							table.insert(v74, v79)
						else
							table.clear(v74)
						end
						if #v74 > v_u_3.Need then
							table.remove(v74, 1)
						end
						local v87 = #v74
						if v_u_3.Need <= v87 then
							local v88 = table.unpack
							local v89 = math.max(v88(v74))
							local v90 = table.unpack
							v87 = v89 - math.min(v90(v74)) > v_u_3.Spread and 0 or v87
						end
						if v_u_3.Need <= v87 then
							v_u_5 = {
								["kind"] = "ExecStrings",
								["note"] = nil,
								["note"] = ("names already loaded %*"):format((table.concat(v_u_8, " ")))
							}
						end
					else
						local v91 = v_u_8
						table.insert(v91, "?")
						if #v_u_8 > v_u_3.Need + 2 then
							table.remove(v_u_8, 1)
						end
					end
					v75 = #v80 <= 0 and 0 or v75 + 1
					if v_u_5 == nil and v_u_3.Need <= v75 then
						v_u_5 = {
							["kind"] = "ExecHook",
							["note"] = nil,
							["note"] = table.concat(v80, ", ")
						}
					end
				end
				p_u_2.wait(v_u_3.Every)
			end
		end)
		local v94 = {
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_5
				local v92 = v_u_5
				if v92 then
					return v92.kind, v92.note
				else
					return nil, nil
				end
			end,
			["Trace"] = function() -- name: Trace
				-- upvalues: (copy) v_u_7, (copy) v_u_8, (ref) v_u_5
				local v93 = v_u_7
				return ("rounds %* measured %* | thrown: tFail %* (freed %* noTick %*) "):format(v93.rounds, v93.measured, v93.tFail, v93.freed, v93.noTick) .. ("noFill %* disagree %* small %* retries %* err %* %* "):format(v93.noFill, v93.disagree, v93.small, v93.retries, v93.err, v93.lastErr) .. ("| hooks %* | seen %* | found %*"):format(v93.hooks, table.concat(v_u_8, " "), not v_u_5 and "no" or v_u_5.kind)
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_4
				v_u_4 = false
			end
		}
		return table.freeze(v94)
	end
})