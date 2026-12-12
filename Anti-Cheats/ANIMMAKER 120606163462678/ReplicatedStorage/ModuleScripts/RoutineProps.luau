-- Path: ReplicatedStorage.Game.Client.Routine.RoutineProps
local v_u_1 = require("@game/ReplicatedStorage/Game/Codec/RoutineFormat")
local v_u_2 = require("@game/ReplicatedStorage/Game/Codec/TextKey")
local v3 = {}
local function v_u_6(p4, p5) -- name: index
	return p4[p5]
end
local function v_u_9(p7, p8) -- name: getAttribute
	return p7:GetAttribute(p8)
end
local function v_u_11(p10) -- name: getChildren
	return p10:GetChildren()
end
local function v_u_14(p12, p13) -- name: getTagged
	return p12:GetTagged(p13)
end
local function v_u_17(p15, p16) -- name: isA
	return p15:IsA(p16)
end
local function v_u_20(p18, p19) -- name: within
	return p18:IsDescendantOf(p19)
end
local function v_u_23(p21, p22) -- name: child
	return p21:FindFirstChild(p22)
end
local function v_u_26(p24, p25) -- name: ofClass
	return p24:FindFirstChildOfClass(p25)
end
local function v_u_30(p27, p28, p29) -- name: whichIs
	return p27:FindFirstChildWhichIsA(p28, p29 == true)
end
local function v_u_35(p31, p32) -- name: sum
	if type(p32) ~= "string" or type(p31) ~= "number" then
		return 0
	end
	local v33 = p31 % 1000000007
	for v34 = 1, #p32 do
		v33 = (v33 * 131 + string.byte(p32, v34)) % 1000000007
	end
	return v33
end
v3.Sum = v_u_35
function v3.List(p_u_36) -- name: List
	-- upvalues: (copy) v_u_14, (copy) v_u_11, (copy) v_u_6, (copy) v_u_9, (copy) v_u_17, (copy) v_u_20, (copy) v_u_23, (copy) v_u_26, (copy) v_u_30, (copy) v_u_35, (copy) v_u_2, (copy) v_u_1
	local v_u_37 = p_u_36.roots
	local v_u_38 = v_u_14
	local v_u_39 = nil
	local function v_u_46(p40, p41, p42)
		-- upvalues: (copy) v_u_38, (copy) v_u_39
		local v43 = v_u_38
		local v44, v45 = pcall(v43, p40, p41, p42)
		if v44 and v45 ~= nil then
			return v45
		else
			return v_u_39
		end
	end
	local v_u_47 = v_u_11
	local v_u_48 = nil
	local function v_u_55(p49, p50, p51)
		-- upvalues: (copy) v_u_47, (copy) v_u_48
		local v52 = v_u_47
		local v53, v54 = pcall(v52, p49, p50, p51)
		if v53 and v54 ~= nil then
			return v54
		else
			return v_u_48
		end
	end
	local v56 = {}
	local v_u_57 = v_u_6
	local v_u_58 = nil
	function v56.get(p59, p60, p61)
		-- upvalues: (copy) v_u_57, (copy) v_u_58
		local v62 = v_u_57
		local v63, v64 = pcall(v62, p59, p60, p61)
		if v63 and v64 ~= nil then
			return v64
		else
			return v_u_58
		end
	end
	local v_u_65 = v_u_9
	local v_u_66 = nil
	function v56.attr(p67, p68, p69)
		-- upvalues: (copy) v_u_65, (copy) v_u_66
		local v70 = v_u_65
		local v71, v72 = pcall(v70, p67, p68, p69)
		if v71 and v72 ~= nil then
			return v72
		else
			return v_u_66
		end
	end
	function v56.kids(p73) -- name: kids
		-- upvalues: (copy) v_u_55
		return v_u_55(p73) or {}
	end
	function v56.tagged(p74) -- name: tagged
		-- upvalues: (copy) v_u_46, (copy) v_u_37
		return v_u_46(v_u_37[6], p74) or {}
	end
	local v_u_75 = v_u_17
	local v_u_76 = false
	function v56.isA(p77, p78, p79)
		-- upvalues: (copy) v_u_75, (copy) v_u_76
		local v80 = v_u_75
		local v81, v82 = pcall(v80, p77, p78, p79)
		if v81 and v82 ~= nil then
			return v82
		else
			return v_u_76
		end
	end
	local v_u_83 = v_u_20
	local v_u_84 = false
	function v56.within(p85, p86, p87)
		-- upvalues: (copy) v_u_83, (copy) v_u_84
		local v88 = v_u_83
		local v89, v90 = pcall(v88, p85, p86, p87)
		if v89 and v90 ~= nil then
			return v90
		else
			return v_u_84
		end
	end
	local v_u_91 = v_u_23
	local v_u_92 = nil
	function v56.child(p93, p94, p95)
		-- upvalues: (copy) v_u_91, (copy) v_u_92
		local v96 = v_u_91
		local v97, v98 = pcall(v96, p93, p94, p95)
		if v97 and v98 ~= nil then
			return v98
		else
			return v_u_92
		end
	end
	local v_u_99 = v_u_26
	local v_u_100 = nil
	function v56.ofClass(p101, p102, p103)
		-- upvalues: (copy) v_u_99, (copy) v_u_100
		local v104 = v_u_99
		local v105, v106 = pcall(v104, p101, p102, p103)
		if v105 and v106 ~= nil then
			return v106
		else
			return v_u_100
		end
	end
	local v_u_107 = v_u_30
	local v_u_108 = nil
	function v56.whichIs(p109, p110, p111)
		-- upvalues: (copy) v_u_107, (copy) v_u_108
		local v112 = v_u_107
		local v113, v114 = pcall(v112, p109, p110, p111)
		if v113 and v114 ~= nil then
			return v114
		else
			return v_u_108
		end
	end
	function v56.fmt(p115, ...) -- name: fmt
		local v116 = string.format
		local v117, v118 = pcall(v116, p115, ...)
		return not v117 and "" or v118
	end
	function v56.text(p119) -- name: text
		-- upvalues: (copy) p_u_36
		return p_u_36.show(p119)
	end
	function v56.kind(p120) -- name: kind
		return typeof(p120)
	end
	v56.sum = v_u_35
	function v56.material(p121) -- name: material
		-- upvalues: (copy) p_u_36
		if p_u_36.materials then
			return p_u_36.materials[p121]
		else
			return nil
		end
	end
	function v56.root(p122) -- name: root
		-- upvalues: (copy) v_u_37
		return v_u_37[p122]
	end
	function v56.clock() -- name: clock
		-- upvalues: (copy) p_u_36
		return p_u_36.clock()
	end
	function v56.serverNow() -- name: serverNow
		-- upvalues: (copy) p_u_36
		return p_u_36.serverNow()
	end
	function v56.find(p123, p124) -- name: find
		if type(p123) == "table" then
			return table.find(p123, p124)
		else
			return nil
		end
	end
	function v56.floor(p125) -- name: floor
		if type(p125) == "number" then
			return math.floor(p125)
		else
			return nil
		end
	end
	function v56.fold(p126) -- name: fold
		-- upvalues: (ref) v_u_2
		return type(p126) ~= "string" and "" or v_u_2.Hex16(p126)
	end
	local v127 = #v_u_1.Props
	local v128 = table.create(v127)
	for v129, v130 in v_u_1.Props do
		v128[v129] = v56[v130] or error(("no prop %*"):format(v130), 0)
	end
	return table.freeze(v128)
end
return table.freeze(v3)