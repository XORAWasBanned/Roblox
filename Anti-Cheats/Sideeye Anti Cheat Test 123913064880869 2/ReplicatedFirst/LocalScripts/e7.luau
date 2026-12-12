-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.e7
(function() -- name: printBanner
	local v1 = {
		"  \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151  \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\149\151     \226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151",
		"\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\149\154\226\149\144\226\150\136\226\150\136\226\149\148\226\149\144\226\149\157\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\149\154\226\149\144\226\150\136\226\150\136\226\149\151 \226\150\136\226\150\136\226\149\148\226\149\144\226\149\157\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157",
		"\226\149\154\226\149\144\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151    \226\150\136\226\150\136\226\149\145  \226\150\136\226\150\136\226\149\145   \226\150\136\226\150\136\226\149\145\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151  \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151    \226\149\154\226\149\144\226\150\136\226\150\136\226\149\148\226\149\144\226\149\157  \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151  ",
		"  \226\149\154\226\149\144\226\149\144\226\149\144\226\150\136\226\150\136\226\149\151  \226\150\136\226\150\136\226\149\145  \226\150\136\226\150\136\226\149\145   \226\150\136\226\150\136\226\149\145\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\157  \226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\157      \226\150\136\226\150\136\226\149\145    \226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\157  ",
		"\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\148\226\149\144\226\149\157\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\148\226\149\144\226\149\157\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151    \226\150\136\226\150\136\226\149\145    \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151",
		"\226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157  \226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157  \226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157    \226\149\154\226\149\144\226\149\157    \226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157"
	}
	for v2, v3 in ipairs(v1) do
		v1[v2] = string.gsub(v3, " ", " \226\128\134")
	end
	print("\n" .. table.concat(v1, "\n") .. "\n\n[+] This game is protected by Sideeye Anti-Cheat\n[+] All systems operational.\n")
end)()
local v_u_4 = script.Parent
local v5 = v_u_4:FindFirstChild("gk2")
local v6
if v5 and v5.Parent then
	v6 = v5
else
	v5 = Instance.new("BindableEvent")
	v5.Name = "gk2"
	v5.Parent = v_u_4
	v6 = v5
end
local v_u_7 = game:GetService("Stats")
local v8 = v_u_4:WaitForChild("Shared", 15)
local v9 = v_u_4:WaitForChild("Modules", 15)
if not (v8 and v9) then
	return
end
local v_u_10 = require(v8:WaitForChild("u5"))
local v_u_11 = require(v9:WaitForChild("m8"))
local v_u_12 = require(v9:WaitForChild("a6"))
local v13 = require(v9:WaitForChild("c3"))
local v14 = require(v9:WaitForChild("b6"))
local v_u_15 = require(v9:WaitForChild("l2"))
local function v20(p16, p17, p18, p19) -- name: report
	-- upvalues: (copy) v_u_11
	v_u_11.report(p16, p17, p18, p19)
end
local v_u_21 = {}
local v_u_22 = {}
local v_u_23 = {}
local v_u_24 = {}
local v_u_25 = Random.new()
local v_u_26 = {}
v6.Event:Connect(function(p27, p28, p29, p30)
	-- upvalues: (copy) v_u_10, (copy) v_u_23, (copy) v_u_21, (copy) v_u_26, (copy) v_u_22, (copy) v_u_24, (copy) v_u_11
	if p27 == v_u_10.DONE then
		local v31 = v_u_23[p28]
		if v31 and p29 == v_u_10.mix(v31, p28, v_u_10.SALT.DONE) then
			v_u_21[p28] = os.clock()
			if p30 == "nocfg" then
				v_u_26[p28] = false
			elseif p30 ~= "busy" then
				v_u_26[p28] = true
				v_u_22[p28] = os.clock()
			end
			v_u_23[p28] = nil
			v_u_24[p28] = nil
		end
	else
		v_u_11.report(p27, p28, p29, p30)
	end
end)
if not v_u_11.init() then
	return
end
local v_u_32 = v_u_11.config(60)
if not v_u_32 or v_u_32.Enabled == false then
	return
end
local v_u_33 = v_u_32.Detections
v_u_11.Trap.configure(v_u_32)
v_u_12.watch(v20, v_u_32)
v13.start(v20, v_u_32, v_u_11)
v_u_15.start(v20, v_u_32, v_u_11)
v14.start(v20, v_u_32, v_u_11)
task.spawn(function()
	-- upvalues: (copy) v_u_33, (copy) v_u_11, (copy) v_u_10, (copy) v_u_32
	local v34 = v_u_33.ThreadGuard
	local v35 = v34 and v34.StaleAfter or 45
	while true do
		local v36 = v_u_11.heartbeat
		local v37 = v_u_10.staleMask
		pcall(v36, v37(v35))
		task.wait(v_u_32.HeartbeatInterval or 5)
	end
end)
local v_u_38 = {}
local v_u_39 = v_u_4:WaitForChild("Actors", 10)
if v_u_39 then
	for _, v40 in ipairs(v_u_39:GetChildren()) do
		if not v40:IsA("Actor") then
			continue
		end
		v_u_38[#v_u_38 + 1] = v40
	end
end
table.sort(v_u_38, function(p41, p42)
	return p41.Name < p42.Name
end)
local v_u_43 = {}
for v44, v45 in ipairs(v_u_38) do
	v_u_43[v44] = v45:FindFirstChildWhichIsA("BaseScript")
end
local function v_u_49(p46, p47, p48) -- name: runScan
	-- upvalues: (copy) v_u_15, (copy) v_u_32
	if p46 == 1 then
		v_u_15.scanGui(p48, v_u_32)
		v_u_15.scanCache(p48, v_u_32)
		return
	elseif p46 == 2 then
		v_u_15.unified(v_u_15.playerGuiRoots(), p48, v_u_32, p47)
	elseif p46 == 3 then
		v_u_15.unified(v_u_15.deepRoots(), p48, v_u_32, p47)
	end
end
local v_u_50 = {}
local function v_u_58(p51, p52) -- name: sendScan
	-- upvalues: (copy) v_u_38, (copy) v_u_23, (copy) v_u_25, (copy) v_u_24, (copy) v_u_26, (copy) v_u_32
	local v53 = v_u_38[p51]
	if not v53 then
		return false
	end
	v_u_23[p51] = v_u_25:NextInteger(1, 2147483646)
	v_u_24[p51] = os.clock()
	local v54 = v53.SendMessage
	local v55 = "scan"
	local v56 = v_u_23[p51]
	local v57
	if v_u_26[p51] then
		v57 = nil
	else
		v57 = v_u_32 or nil
	end
	return pcall(v54, v53, v55, p51, p52, v56, v57)
end
local function v_u_76(p_u_59) -- name: deepScan
	-- upvalues: (copy) v_u_23, (copy) v_u_38, (copy) v_u_43, (copy) v_u_39, (copy) v_u_4, (copy) v_u_58, (copy) v_u_50, (copy) v_u_49, (copy) v_u_11
	if v_u_23[3] then
		return
	end
	if v_u_38[3] then
		local v_u_60 = v_u_38[3]
		local v_u_61 = 3
		local function v63()
			-- upvalues: (ref) v_u_43, (copy) v_u_61, (copy) v_u_60, (ref) v_u_39, (ref) v_u_4
			local v62 = v_u_43[v_u_61]
			return (v_u_60.Parent ~= v_u_39 or v_u_39.Parent ~= v_u_4) and true or (not v62 or (v62.Parent ~= v_u_60 and true or not v62.Enabled))
		end
		local v64, v65 = pcall(v63)
		if v64 and not v65 and v_u_58(3, p_u_59) then
			return
		end
	end
	v_u_23[3] = nil
	if v_u_50[3] then
		return
	end
	v_u_50[3] = true
	local v_u_66 = 3
	task.spawn(function()
		-- upvalues: (ref) v_u_49, (copy) v_u_66, (copy) p_u_59, (ref) v_u_11, (ref) v_u_50
		local v67 = {}
		local v68 = v_u_49
		local v69 = v_u_66
		local v70 = p_u_59 or "PreloadAsync_UnifiedScan[Fallback]"
		pcall(v68, v69, v70, v67)
		for _, v71 in ipairs(v67) do
			local v72 = v71[1]
			local v73 = v71[2]
			local v74 = v71[3]
			local v75 = v71[4]
			v_u_11.report(v72, v73, v74, v75)
		end
		v_u_50[v_u_66] = false
	end)
end
task.spawn(function()
	-- upvalues: (copy) v_u_33, (copy) v_u_12, (copy) v_u_32, (copy) v_u_11
	local v77 = v_u_33.EnvironmentScan
	if v77 and v77.Enabled then
		while true do
			local v78 = {}
			local v79 = v_u_12.scan
			local v80 = v_u_32
			pcall(v79, v78, v80)
			for _, v81 in ipairs(v78) do
				local v82 = v81[1]
				local v83 = v81[2]
				local v84 = v81[3]
				local v85 = v81[4]
				v_u_11.report(v82, v83, v84, v85)
			end
			task.wait(v_u_32.ScanInterval or 6)
		end
	else
		return
	end
end)
local v_u_86 = v_u_33.MemorySpike
local v_u_87 = v_u_33.SaveInstance
local v_u_88 = v_u_87 and (v_u_87.AltTabEnabled == true or v_u_87.AltTabEnabled == nil and v_u_87.Enabled) and (v_u_87.AltTabPunish ~= false and v_u_87.AltTabInstanceDelta)
if v_u_88 then
	v_u_88 = v_u_87.AltTabInstanceDelta > 0
end
if v_u_86 and v_u_86.Enabled or v_u_88 then
	task.spawn(function()
		-- upvalues: (copy) v_u_7, (copy) v_u_88, (copy) v_u_86, (copy) v_u_10, (copy) v_u_87, (copy) v_u_11, (ref) v_u_76
		local function v89()
			-- upvalues: (ref) v_u_7
			return v_u_7.InstanceCount
		end
		local v90, v91 = pcall(v89)
		if not v90 then
			return
		end
		local function v92()
			-- upvalues: (ref) v_u_7
			return v_u_7:GetTotalMemoryUsageMb()
		end
		local v93, v94 = pcall(v92)
		local v95 = 0
		local v96 = 0
		local v_u_97 = true
		local v_u_98 = os.clock()
		if v_u_88 then
			local v99 = game.GetService
			local v100 = game
			local v101, v_u_102 = pcall(v99, v100, "UserInputService")
			if v101 and v_u_102 then
				pcall(function()
					-- upvalues: (copy) v_u_102, (ref) v_u_97, (ref) v_u_98
					v_u_102.WindowFocused:Connect(function()
						-- upvalues: (ref) v_u_97, (ref) v_u_98
						v_u_97 = true
						v_u_98 = os.clock()
					end)
					v_u_102.WindowFocusReleased:Connect(function()
						-- upvalues: (ref) v_u_97, (ref) v_u_98
						v_u_97 = false
						v_u_98 = os.clock()
					end)
				end)
			end
		end
		local v103 = v_u_86 and v_u_86.SampleInterval
		if not v103 then
			v103 = 1
		end
		while true do
			task.wait(v103)
			v_u_10.beat(7)
			local function v104()
				-- upvalues: (ref) v_u_7
				return v_u_7.InstanceCount
			end
			local v105, v106 = pcall(v104)
			if v105 then
				local v107 = v106 - v91
				if v_u_88 and (not v_u_97 and os.clock() - v_u_98 > (v_u_87.FocusGrace or 2)) then
					if v_u_87.AltTabInstanceDelta * 2.5 <= v107 then
						local v108 = v_u_10.CODES.SPIKE
						local v109 = math.min(v107, 9999999)
						local v110 = tostring(v109)
						v_u_11.report(v108, 3, v110, "ALTTAB")
					elseif v_u_87.AltTabInstanceDelta <= v107 then
						v96 = v96 + 1
						if v96 >= 3 then
							local v111 = v_u_10.CODES.SPIKE
							local v112 = math.min(v107, 9999999)
							local v113 = tostring(v112)
							v_u_11.report(v111, 3, v113, "ALTTAB")
							v96 = 0
						end
					else
						local v114 = v96 - 1
						v96 = math.max(0, v114)
					end
				elseif v_u_87 and (v_u_87.Enabled and (v_u_87.AltTabInstanceDelta or 1500) * 1.5 <= v107) then
					local v115 = v_u_10.CODES.SPIKE
					local v116 = math.min(v107, 9999999)
					local v117 = tostring(v116)
					v_u_11.report(v115, 4, v117, "SAVEDUMP")
				else
					v96 = 0
				end
				if v_u_86 and (v_u_86.Enabled and v_u_86.InstanceSpikeDelta <= v107) then
					if v_u_86.ReportInstanceSpike then
						local v118 = v_u_10.CODES.SPIKE
						v_u_11.report(v118, 1, nil, nil)
					end
					if os.clock() - v95 >= v_u_86.DeepScanCooldown then
						v95 = os.clock()
						v_u_76(("PreloadAsync_UnifiedScan[InstanceSpike_Delta_%d]"):format(v107))
					end
				end
			else
				v106 = v91
			end
			local v119
			if v93 and (v_u_86 and v_u_86.Enabled) then
				local function v120()
					-- upvalues: (ref) v_u_7
					return v_u_7:GetTotalMemoryUsageMb()
				end
				local v121
				v121, v119 = pcall(v120)
				if v121 then
					if v119 - v94 >= v_u_86.MemorySpikeMB and v_u_86.ReportMemorySpike then
						local v122 = v_u_10.CODES.SPIKE
						v_u_11.report(v122, 2, nil, nil)
					end
				else
					v119 = v94
				end
			else
				v119 = v94
			end
			v94 = v119
			v91 = v106
		end
	end)
else
	task.spawn(function()
		-- upvalues: (copy) v_u_10
		while true do
			v_u_10.beat(7)
			task.wait(5)
		end
	end)
end
task.wait(v_u_32.StartupDelay or 3)
local v123 = v_u_33.ThreadGuard
local v124 = v123 and (v123.ActorTimeout or 90) or 90
local v125 = (v_u_32.ScanInterval or 6) * 4
local v126 = math.max(v125, 8)
local v127 = os.clock()
local v128 = { 1, 2 }
while true do
	v_u_10.beat(1)
	local v129 = os.clock()
	for v_u_130, v_u_131 in ipairs(v_u_38) do
		if v_u_23[v_u_130] and v124 < v129 - (v_u_24[v_u_130] or v127) then
			v_u_23[v_u_130] = nil
			v_u_24[v_u_130] = nil
		end
		if not (v123 and v123.Enabled) then
			continue
		end
		local v133, v134 = pcall(function()
			-- upvalues: (copy) v_u_43, (copy) v_u_130, (copy) v_u_131, (copy) v_u_39, (copy) v_u_4
			local v132 = v_u_43[v_u_130]
			return (v_u_131.Parent ~= v_u_39 or v_u_39.Parent ~= v_u_4) and true or (not v132 or (v132.Parent ~= v_u_131 and true or not v132.Enabled))
		end)
		if v133 and not v134 then
			continue
		end
		local v135 = v_u_10.CODES.GUARD
		local v136 = 800 + v_u_130
		v_u_11.report(v135, v136, nil, nil)
	end
	for _, v_u_137 in ipairs(v128) do
		local v_u_138 = v_u_38[v_u_137]
		local v139 = v_u_138 ~= nil
		if v_u_138 and not v_u_23[v_u_137] then
			v139 = v_u_58(v_u_137, "PreloadAsync_UnifiedScan[PlayerGui]")
		end
		if v139 then
			if v_u_138 then
				local v141, v142 = pcall(function()
					-- upvalues: (copy) v_u_43, (copy) v_u_137, (copy) v_u_138, (copy) v_u_39, (copy) v_u_4
					local v140 = v_u_43[v_u_137]
					return (v_u_138.Parent ~= v_u_39 or v_u_39.Parent ~= v_u_4) and true or (not v140 or (v140.Parent ~= v_u_138 and true or not v140.Enabled))
				end)
				if v141 and not v142 then
					if v124 >= v129 - (v_u_21[v_u_137] or v127) and v126 >= v129 - (v_u_22[v_u_137] or v127) then
						continue
					end
				end
			elseif v124 >= v129 - (v_u_21[v_u_137] or v127) and v126 >= v129 - (v_u_22[v_u_137] or v127) then
				continue
			end
		end
		if v_u_50[v_u_137] then
			continue
		end
		v_u_50[v_u_137] = true
		local v_u_143 = nil
		task.spawn(function()
			-- upvalues: (copy) v_u_49, (copy) v_u_137, (copy) v_u_143, (copy) v_u_11, (copy) v_u_50
			local v144 = {}
			local v145 = v_u_49
			local v146 = v_u_137
			local v147 = v_u_143 or "PreloadAsync_UnifiedScan[Fallback]"
			pcall(v145, v146, v147, v144)
			for _, v148 in ipairs(v144) do
				local v149 = v148[1]
				local v150 = v148[2]
				local v151 = v148[3]
				local v152 = v148[4]
				v_u_11.report(v149, v150, v151, v152)
			end
			v_u_50[v_u_137] = false
		end)
	end
	task.wait(v_u_32.ScanInterval or 6)
end