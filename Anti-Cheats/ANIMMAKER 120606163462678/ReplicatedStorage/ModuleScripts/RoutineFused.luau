-- Path: ReplicatedStorage.Game.Client.Routine.RoutineFused
local v1 = require("@game/ReplicatedStorage/Game/Codec/RoutineFormat")
require("./RoutineSteps")
local v_u_2 = bit32.bxor
local v_u_3 = bit32.lrotate
local v_u_4 = v1.Code
local v_u_5 = v1.Note
local v26 = {
	[60] = function(p6, p7)
		local v_u_8 = p6[1]
		local v_u_9 = p6[2]
		local v_u_10 = p6[3]
		local v_u_11 = p7.K[p6[4]]
		local v_u_12 = p7.K[p6[5]]
		return function(p13)
			-- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_11, (copy) v_u_10, (copy) v_u_12
			p13[v_u_8] = (p13[v_u_9] * v_u_11 + p13[v_u_10]) % v_u_12
			return nil
		end
	end,
	[61] = function(p14)
		-- upvalues: (copy) v_u_2, (copy) v_u_3
		local v_u_15 = p14[1]
		local v_u_16 = p14[2]
		local v_u_17 = p14[3]
		local v_u_18 = p14[4]
		return function(p19)
			-- upvalues: (copy) v_u_15, (copy) v_u_16, (copy) v_u_17, (ref) v_u_2, (copy) v_u_18, (ref) v_u_3
			p19[v_u_15] = v_u_3(v_u_2(p19[v_u_16], p19[v_u_17]), v_u_18)
			return nil
		end
	end,
	[62] = function(p20)
		-- upvalues: (copy) v_u_3
		local v_u_21 = p20[1]
		local v_u_22 = p20[2]
		local v_u_23 = p20[3]
		local v_u_24 = p20[4]
		return function(p25)
			-- upvalues: (copy) v_u_21, (copy) v_u_22, (copy) v_u_23, (copy) v_u_24, (ref) v_u_3
			p25[v_u_21] = v_u_3(p25[v_u_22] + p25[v_u_23], v_u_24)
			return nil
		end
	end
}
local function v35(p27, p28) -- name: callEq
	local v_u_29 = p27[1]
	local v_u_30 = p28.H[p27[2]]
	local v_u_31 = p27[3]
	local v_u_32 = p28.K[p27[4]]
	local v_u_33 = p28.K[p27[5]]
	return function(p34)
		-- upvalues: (copy) v_u_29, (copy) v_u_30, (copy) v_u_31, (copy) v_u_32, (copy) v_u_33
		p34[v_u_29] = v_u_30(p34[v_u_31], v_u_32) == v_u_33
		return nil
	end
end
v26[63] = v35
v26[64] = v35
v26[65] = function(p36, p37)
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v_u_38 = p36[1]
	local v_u_39 = p37.K[p36[2]]
	return function(p40)
		-- upvalues: (copy) v_u_38, (ref) v_u_4, (ref) v_u_5, (copy) v_u_39
		if p40[v_u_38] then
			return nil
		end
		local v41 = v_u_5
		p40[v_u_4] = v_u_39
		p40[v41] = nil
		return 2
	end
end
v26[66] = function(p42, p43)
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v_u_44 = p42[1]
	local v_u_45 = p43.K[p42[2]]
	return function(p46)
		-- upvalues: (copy) v_u_44, (ref) v_u_4, (ref) v_u_5, (copy) v_u_45
		if not p46[v_u_44] then
			return nil
		end
		local v47 = v_u_5
		p46[v_u_4] = v_u_45
		p46[v47] = nil
		return 2
	end
end
local function v55(p48, p49) -- name: oneEq
	local v_u_50 = p48[1]
	local v_u_51 = p49.H[p48[2]]
	local v_u_52 = p48[3]
	local v_u_53 = p49.K[p48[4]]
	return function(p54)
		-- upvalues: (copy) v_u_50, (copy) v_u_51, (copy) v_u_52, (copy) v_u_53
		p54[v_u_50] = v_u_51(p54[v_u_52]) == v_u_53
		return nil
	end
end
v26[67] = v55
v26[70] = v55
v26[68] = function(p56, p57)
	local v_u_58 = p56[1]
	local v_u_59 = p57.H[p56[2]]
	local v_u_60 = p57.H[p56[3]]
	local v_u_61 = p56[4]
	local v_u_62 = p57.K[p56[5]]
	return function(p63)
		-- upvalues: (copy) v_u_58, (copy) v_u_60, (copy) v_u_59, (copy) v_u_61, (copy) v_u_62
		local v64 = p63[v_u_58]
		v64[#v64 + 1] = v_u_60(v_u_59(p63[v_u_61], v_u_62))
		return nil
	end
end
v26[69] = function(p65, p66)
	local v_u_67 = p65[1]
	local v_u_68 = p65[2]
	local v_u_69 = p65[3]
	local v_u_70 = p66.K[p65[4]]
	return function(p71)
		-- upvalues: (copy) v_u_67, (copy) v_u_68, (copy) v_u_69, (copy) v_u_70
		local v72 = v_u_67
		local v73 = p71[v_u_68] - p71[v_u_69]
		p71[v72] = math.abs(v73) < v_u_70
		return nil
	end
end
return table.freeze(v26)