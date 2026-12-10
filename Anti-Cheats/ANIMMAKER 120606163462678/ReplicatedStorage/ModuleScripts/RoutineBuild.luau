-- Path: ReplicatedStorage.Game.Client.Routine.RoutineBuild
local v_u_1 = require("@game/ReplicatedStorage/Game/Config/RoutineConfig")
local v_u_2 = require("@game/ReplicatedStorage/Game/Codec/RoutineFormat")
local v_u_3 = require("./RoutineFused")
require("./RoutineRead")
local v_u_4 = require("./RoutineSteps")
local v5 = {}
local v_u_6 = v_u_2.Code
local v_u_7 = v_u_2.Note
local v_u_8 = v_u_2.Fault
local function v_u_9() -- name: none
	return nil
end
local function v_u_22(p_u_10) -- name: runner
	-- upvalues: (copy) v_u_9
	local v_u_11 = #p_u_10
	if v_u_11 == 0 then
		return v_u_9
	end
	if v_u_11 == 1 then
		return p_u_10[1]
	end
	local v_u_12 = p_u_10[1]
	local v_u_13 = p_u_10[2]
	local v_u_14 = p_u_10[3]
	local v_u_15 = p_u_10[4]
	return v_u_11 == 2 and function(p16)
		-- upvalues: (copy) v_u_12, (copy) v_u_13
		return v_u_12(p16) or v_u_13(p16)
	end or (v_u_11 == 3 and function(p17)
		-- upvalues: (copy) v_u_12, (copy) v_u_13, (copy) v_u_14
		return v_u_12(p17) or (v_u_13(p17) or v_u_14(p17))
	end or (v_u_11 == 4 and function(p18)
		-- upvalues: (copy) v_u_12, (copy) v_u_13, (copy) v_u_14, (copy) v_u_15
		return v_u_12(p18) or (v_u_13(p18) or (v_u_14(p18) or v_u_15(p18)))
	end or function(p19)
		-- upvalues: (copy) v_u_11, (copy) p_u_10
		for v20 = 1, v_u_11 do
			local v21 = p_u_10[v20](p19)
			if not v21 then
				continue
			end
			return v21
		end
		return nil
	end))
end
function v5.Build(p23, p24, p25) -- name: Build
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_2, (copy) v_u_1, (copy) v_u_22, (copy) v_u_7, (copy) v_u_6, (copy) v_u_8
	local v26 = #p23.props
	local v27 = table.create(v26)
	for v28, v29 in p23.props do
		v27[v28] = p24[v29] or error("prop", 0)
	end
	local v30 = {
		["K"] = p23.consts,
		["H"] = v27
	}
	local v31 = p23.keeps
	v30.S = table.create(v31)
	v30.B = {}
	local v32 = table.create(5, 0)
	local v33 = 0
	for v34 = #p23.blocks, 1, -1 do
		local v35 = p23.blocks[v34]
		local v36 = #v35.ids
		local v37 = table.create(v36)
		local v38 = 0
		for v39, v40 in v35.ids do
			local v41 = v_u_4[v40] or v_u_3[v40]
			if v41 == nil then
				error("move", 0)
			end
			local v42 = #v_u_2.ById[v40].sig
			table.move(v35.ops, v38 + 1, v38 + v42, 1, v32)
			v38 = v38 + v42
			v37[v39] = v41(v32, v30)
			v33 = v33 + 1
			if not p25 or v33 % v_u_1.Every ~= 0 then
				continue
			end
			p25()
		end
		v30.B[v34] = v_u_22(v37)
	end
	local v_u_43 = {}
	for _, v44 in p23.entries do
		v_u_43[v44.slot] = {
			["run"] = v30.B[v44.block],
			["inputs"] = v44.inputs
		}
	end
	local v45 = v_u_7
	local v_u_46 = table.create(v45)
	local v57 = {
		["Run"] = function(p47, p48) -- name: Run
			-- upvalues: (copy) v_u_43, (copy) v_u_46, (ref) v_u_6, (ref) v_u_7, (ref) v_u_8
			local v49 = v_u_43[p47]
			if v49 == nil then
				return nil, nil
			else
				if p48 then
					for v50, v51 in v49.inputs do
						v_u_46[v51] = p48[v50]
					end
				end
				local v52 = v_u_46
				local v53 = v_u_7
				v_u_46[v_u_6] = nil
				v52[v53] = nil
				local v54 = v49.run
				local v55 = v_u_46
				if pcall(v54, v55) then
					return v_u_46[v_u_6], v_u_46[v_u_7]
				else
					return v_u_8, nil
				end
			end
		end,
		["Has"] = function(p56) -- name: Has
			-- upvalues: (copy) v_u_43
			return v_u_43[p56] ~= nil
		end
	}
	return table.freeze(v57)
end
return table.freeze(v5)