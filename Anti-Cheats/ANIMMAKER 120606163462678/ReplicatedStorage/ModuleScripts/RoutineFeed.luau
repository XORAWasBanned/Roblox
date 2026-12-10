-- Path: ReplicatedStorage.Game.Client.Routine.RoutineFeed
local v_u_1 = require("@game/ReplicatedStorage/Game/Codec/PackNoise")
local v_u_2 = require("./RoutineBuild")
local v_u_3 = require("@game/ReplicatedStorage/Game/Config/RoutineConfig")
local v_u_4 = require("@game/ReplicatedStorage/Game/Codec/RoutineFormat")
require("./RoutineProps")
local v_u_5 = require("./RoutineRead")
local v6 = {}
local v_u_7 = v_u_3.Up
local v_u_8 = v_u_3.Down
local v_u_9 = (v_u_3.MaxBytes + 8 + v_u_3.ChunkBytes - 1) // v_u_3.ChunkBytes
function v6.new(p_u_10) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_7, (copy) v_u_5, (copy) v_u_2, (copy) v_u_4, (copy) v_u_9, (copy) v_u_8
	local v_u_11 = nil
	local v_u_12 = nil
	local v_u_13 = 0
	local v_u_14 = nil
	local v_u_15 = nil
	local v_u_16 = 0
	local v_u_17 = false
	local function v_u_37(p18, p19, p20, p21) -- name: load
		-- upvalues: (copy) p_u_10, (ref) v_u_3, (ref) v_u_1, (ref) v_u_17, (ref) v_u_7, (ref) v_u_5, (ref) v_u_2, (ref) v_u_16, (ref) v_u_15, (ref) v_u_4
		local v_u_22 = p_u_10.clock()
		local function v23() -- name: pause
			-- upvalues: (ref) p_u_10, (ref) v_u_22, (ref) v_u_3
			if p_u_10.clock() - v_u_22 > v_u_3.Budget then
				p_u_10.yield()
				v_u_22 = p_u_10.clock()
			end
		end
		local v24 = v_u_1.Derive(p20, p18)
		local v25, v26, v27 = v_u_1.Open(v24, p18, p21, p19, v23)
		if v_u_17 then
			return
		elseif v25 == nil then
			p_u_10.send({ v_u_7.Fail, p18, v_u_3.Fail.Sum })
			return
		else
			local v28 = v_u_5.Read(v25, v_u_1.Mark(v24), v23)
			if v_u_17 then
				return
			elseif v28 == nil then
				p_u_10.send({ v_u_7.Fail, p18, v_u_3.Fail.Shape })
				return
			else
				local v29 = v_u_2.Build
				local v30 = p_u_10.props
				local v31, v32 = pcall(v29, v28, v30, v23)
				if v_u_17 or p18 <= v_u_16 then
					return
				elseif v31 then
					v_u_15 = v32
					v_u_16 = p18
					local v33 = v32.Run(v_u_4.Slots.warm)
					local v34 = p_u_10.send
					local v35 = {}
					local v36 = v_u_7.Ready
					if type(v33) ~= "number" then
						v33 = v_u_4.Fault
					end
					__set_list(v35, 1, {v36, p18, v26, v27, v33})
					v34(v35)
				else
					p_u_10.send({ v_u_7.Fail, p18, v_u_3.Fail.Build })
				end
			end
		end
	end
	local function v_u_59(p38) -- name: part
		-- upvalues: (ref) v_u_12, (ref) v_u_13, (ref) v_u_16, (ref) v_u_9, (ref) v_u_3, (ref) v_u_14, (ref) v_u_11, (copy) p_u_10, (copy) v_u_37
		local v_u_39 = p38[2]
		local v40 = p38[3]
		local v41 = p38[4]
		local v42 = p38[5]
		if v_u_12 ~= nil then
			local v43 = v_u_13
			local v44
			if type(v_u_39) == "number" and (v_u_39 == math.floor(v_u_39) and v43 <= v_u_39) then
				v44 = v_u_39 <= 2147483648
			else
				v44 = false
			end
			if v44 and v_u_39 > v_u_16 then
				local v45 = v_u_9
				local v46
				if type(v41) == "number" and (v41 == math.floor(v41) and v41 >= 1) then
					v46 = v41 <= v45
				else
					v46 = false
				end
				if v46 then
					local v47
					if type(v40) == "number" and (v40 == math.floor(v40) and v40 >= 1) then
						v47 = v40 <= v41
					else
						v47 = false
					end
					if v47 and typeof(v42) == "buffer" then
						local v48 = buffer.len(v42)
						if v48 < 1 or v_u_3.ChunkBytes < v48 then
							return
						else
							local v49 = v_u_14
							if v49 == nil or v49.epoch < v_u_39 then
								v49 = {
									["epoch"] = nil,
									["count"] = nil,
									["got"] = 0,
									["list"] = nil,
									["bytes"] = 0,
									["epoch"] = v_u_39,
									["count"] = v41,
									["list"] = table.create(v41)
								}
								v_u_14 = v49
							end
							assert(v49)
							if v_u_39 == v49.epoch and (v41 == v49.count and (v49.list[v40] == nil and v49.bytes + v48 <= v_u_3.MaxBytes + 8)) then
								local v50 = v49.list
								local v51 = v49.got + 1
								local v52 = v49.bytes + v48
								v50[v40] = v42
								v49.got = v51
								v49.bytes = v52
								if v49.got >= v49.count then
									v_u_14 = nil
									local v_u_53 = buffer.create(v49.bytes)
									local v54 = 0
									for _, v55 in v49.list do
										buffer.copy(v_u_53, v54, v55)
										v54 = v54 + buffer.len(v55)
									end
									local v_u_56 = v_u_12
									local v_u_57 = v_u_11
									p_u_10.spawn(function()
										-- upvalues: (ref) v_u_37, (copy) v_u_39, (copy) v_u_53, (copy) v_u_56, (copy) v_u_57
										local v58 = v_u_57
										v_u_37(v_u_39, v_u_53, v_u_56, (buffer.readu32(v58, 0)))
									end)
								end
							else
								return
							end
						end
					end
				end
			end
		end
	end
	local v65 = {
		["Start"] = function() -- name: Start
			-- upvalues: (copy) p_u_10, (ref) v_u_7
			p_u_10.send({ v_u_7.Hi })
		end,
		["Again"] = function() -- name: Again
			-- upvalues: (ref) v_u_17, (ref) v_u_11, (copy) p_u_10, (ref) v_u_7
			if v_u_17 or v_u_11 ~= nil then
				return false
			end
			p_u_10.send({ v_u_7.Hi })
			return true
		end,
		["Message"] = function(p60) -- name: Message
			-- upvalues: (ref) v_u_17, (ref) v_u_8, (ref) v_u_11, (ref) v_u_13, (ref) v_u_12, (ref) v_u_1, (copy) p_u_10, (copy) v_u_59
			if v_u_17 or type(p60) ~= "table" then
				return
			else
				local v61 = p60[1]
				if v61 == v_u_8.Seed and v_u_11 == nil then
					local v62 = p60[2]
					local v63 = p60[3]
					if typeof(v62) == "buffer" and buffer.len(v62) == 16 then
						local v64
						if type(v63) == "number" and (v63 == math.floor(v63) and v63 >= 1) then
							v64 = v63 <= 2147483648
						else
							v64 = false
						end
						if v64 then
							v_u_11 = v62
							v_u_13 = v63
							v_u_12 = v_u_1.Key(v62, p_u_10.userId, p_u_10.place)
							return
						end
					end
				elseif v61 == v_u_8.Part then
					v_u_59(p60)
				end
			end
		end,
		["Current"] = function() -- name: Current
			-- upvalues: (ref) v_u_15
			return v_u_15
		end,
		["Epoch"] = function() -- name: Epoch
			-- upvalues: (ref) v_u_16
			return v_u_16
		end,
		["Destroy"] = function() -- name: Destroy
			-- upvalues: (ref) v_u_17, (ref) v_u_15, (ref) v_u_14
			v_u_17 = true
			v_u_15 = nil
			v_u_14 = nil
		end
	}
	return table.freeze(v65)
end
return table.freeze(v6)