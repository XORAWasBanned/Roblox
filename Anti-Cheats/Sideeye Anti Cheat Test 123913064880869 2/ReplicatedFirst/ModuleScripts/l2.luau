-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.l2
local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("StarterGui")
local v_u_3 = game:GetService("ContentProvider")
local v_u_4 = require(script.Parent.Parent.Shared.u5)
local v5 = {}
local v6 = game.GetService
local v7 = game
local v8, v_u_9 = pcall(v6, v7, "CoreGui")
if not v8 then
	v_u_9 = nil
end
local v_u_10 = {
	["TextLabel"] = true,
	["TextButton"] = true,
	["TextBox"] = true
}
local v_u_11 = {
	["BodyVelocity"] = true,
	["BodyGyro"] = true,
	["BodyPosition"] = true,
	["BodyAngularVelocity"] = true,
	["BodyThrust"] = true,
	["LinearVelocity"] = true,
	["AngularVelocity"] = true,
	["AlignPosition"] = true,
	["AlignOrientation"] = true,
	["VectorForce"] = true
}
local function v_u_15(p12) -- name: lowerSet
	local v13 = {}
	for _, v14 in ipairs(p12 or {}) do
		v13[string.lower((tostring(v14)))] = true
	end
	return v13
end
local function v_u_25(p16) -- name: compileSignatures
	-- upvalues: (copy) v_u_15
	local v17 = {}
	for v18, v19 in ipairs(p16.Signatures or {}) do
		local v20 = {}
		for _, v21 in ipairs(v19.StrongTexts or {}) do
			v20[#v20 + 1] = string.lower(v21)
		end
		local v22 = {}
		for _, v23 in ipairs(v19.Keywords or {}) do
			v22[#v22 + 1] = { "%f[%w]" .. string.gsub(string.lower(v23), "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0") .. "%f[%W]", 1 }
		end
		for _, v24 in ipairs(v19.StrongKeywords or {}) do
			v22[#v22 + 1] = { "%f[%w]" .. string.gsub(string.lower(v24), "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0") .. "%f[%W]", 2 }
		end
		v17[v18] = {
			["strong"] = v20,
			["texts"] = v_u_15(v19.Texts),
			["names"] = v_u_15(v19.Names),
			["min"] = v19.MinScore or 6,
			["strongNames"] = v_u_15(v19.StrongNames),
			["keywords"] = v22,
			["minKw"] = v19.MinKeywords or 3,
			["verifyOwner"] = v19.VerifyOwner == true
		}
	end
	return v17
end
local function v_u_50(p26, p27) -- name: evaluateGui
	-- upvalues: (copy) v_u_10
	local v28 = p26.GetDescendants
	local v29, v30 = pcall(v28, p26)
	if not v29 then
		return nil
	end
	for v31, v32 in ipairs(p27) do
		if v32.strongNames[string.lower(p26.Name)] then
			local v33 = p26.Name
			return v31, ("gui name \"%s\""):format((string.sub(v33, 1, 40)))
		end
		local v34 = {}
		local v35 = {}
		local v36 = {}
		local v37 = 0
		local v38 = {}
		local v39 = 0
		for _, v40 in ipairs(v30) do
			local v41 = string.lower(v40.Name)
			if v32.strongNames[v41] then
				local v42 = v40.Name
				return v31, ("element \"%s\""):format((string.sub(v42, 1, 40)))
			end
			if v32.names[v41] and not v34[v41] then
				v34[v41] = true
				v39 = v39 + 1
			end
			if not v_u_10[v40.ClassName] then
				continue
			end
			local v43 = v40.Text
			if v40.ClassName == "TextBox" and v40.PlaceholderText ~= "" then
				v43 = v43 .. "\n" .. v40.PlaceholderText
			end
			local v44 = string.lower(v43)
			for _, v45 in ipairs(v32.strong) do
				if not string.find(v44, v45, 1, true) then
					continue
				end
				return v31, ("text \"%s\""):format((string.sub(v43, 1, 40)))
			end
			if v32.texts[v44] and not v35[v44] then
				v35[v44] = true
				v39 = v39 + 1
			end
			for v46, v47 in ipairs(v32.keywords) do
				if v36[v46] or not string.find(v44, v47[1]) then
					continue
				end
				v36[v46] = true
				v37 = v37 + v47[2]
				v38[#v38 + 1] = string.gsub(string.sub(v43, 1, 24), "%s+", " ")
			end
		end
		if #v32.keywords <= 0 or v32.minKw > v37 then
			if #v32.keywords ~= 0 or v32.min > v39 then
				break
			end
			return v31, ("layout match %d/%d"):format(v39, v32.min)
		end
		local v48 = table.concat
		local v49 = #v38
		return v31, ("cheat terms (score %d): %s"):format(v37, v48(v38, ", ", 1, (math.min(v49, 5))))
	end
	return nil
end
local function v_u_71(p_u_51, p_u_52, p_u_53) -- name: watchGuis
	-- upvalues: (copy) v_u_1, (copy) v_u_25, (copy) v_u_2, (copy) v_u_50, (copy) v_u_4
	local v54 = v_u_1.LocalPlayer
	if v54 then
		local v_u_55 = v_u_25(p_u_52)
		if #v_u_55 == 0 then
			return
		else
			local v_u_56 = v54:WaitForChild("PlayerGui", 30)
			if v_u_56 then
				local v_u_57 = {}
				local function v_u_65(p58) -- name: check
					-- upvalues: (copy) v_u_57, (copy) p_u_53, (ref) v_u_2, (ref) v_u_50, (copy) v_u_55, (copy) p_u_52, (copy) p_u_51, (ref) v_u_4
					v_u_57[p58] = nil
					if p58.Parent then
						if p_u_53 and (p_u_53.isOwnGui and p_u_53.isOwnGui(p58)) or v_u_2:FindFirstChild(p58.Name) then
							return
						elseif p58.Name == "Freecam" and (p_u_53 and p_u_53.freecamAllowed()) then
							return
						else
							local v59, v60 = v_u_50(p58, v_u_55)
							if v59 then
								local v61 = p58.Name
								local v62 = ("%s\n%s"):format(string.sub(v61, 1, 40), v60)
								local v63 = v_u_55[v59].verifyOwner or p58.Name == "SideeyeAdmin"
								if p_u_52.Neutralize ~= false and not v63 then
									local v64 = p58.Destroy
									pcall(v64, p58)
								end
								p_u_51(v_u_4.CODES.FPRINT, v59, v62, v63 and ("FP:%d:%s"):format(v59, p58.Name) or "FP:" .. v59)
							end
						end
					else
						return
					end
				end
				v_u_56.DescendantAdded:Connect(function(p66)
					-- upvalues: (copy) v_u_56, (copy) v_u_57, (copy) v_u_65
					while p66 and p66.Parent ~= v_u_56 do
						p66 = p66.Parent
					end
					if p66 and not v_u_57[p66] then
						v_u_57[p66] = true
						task.delay(0.15, v_u_65, p66)
					end
				end)
				task.spawn(function()
					-- upvalues: (ref) v_u_4, (copy) v_u_56, (copy) v_u_57, (copy) v_u_65, (copy) p_u_52
					while true do
						v_u_4.beat(5)
						for _, v67 in ipairs(v_u_56:GetChildren()) do
							if v_u_57[v67] then
								continue
							end
							local v68 = v_u_65
							pcall(v68, v67)
						end
						local v69 = task.wait
						local v70 = p_u_52.SweepInterval or 1.5
						v69((math.max(v70, 0.5)))
					end
				end)
			end
		end
	else
		return
	end
end
local function v_u_77(p72, p73) -- name: relPath
	local v74 = p72.Parent
	local v75 = {}
	while v74 and v74 ~= p73 do
		local v76 = v74.Name
		table.insert(v75, 1, v76)
		v74 = v74.Parent
	end
	return table.concat(v75, "/")
end
local function v_u_85(p78) -- name: iconMap
	local v79 = p78.Detections.GuiFingerprint
	if not (v79 and v79.Enabled) then
		return nil
	end
	local v80 = {}
	local v81 = false
	for v82, v83 in ipairs(v79.Signatures or {}) do
		for _, v84 in ipairs(v83.IconIds or {}) do
			v80[tostring(v84)] = v82
			v81 = true
		end
	end
	return v81 and v80 and v80 or nil
end
local function v_u_88(p86) -- name: customAssetRules
	-- upvalues: (copy) v_u_15
	local v87 = p86.Detections.CustomAsset
	return v87 and v87.Enabled and {
		["suspicious"] = v_u_15(v87.SuspiciousRoots),
		["allowed"] = v_u_15(v87.AllowedRoots),
		["knownFiles"] = v_u_15(v87.KnownFiles),
		["media"] = v_u_15(v87.MediaExtensions),
		["strict"] = v87.StrictMode == true,
		["maxFiles"] = v87.MaxFilesListed or 6
	} or nil
end
local function v_u_98(p89, p90) -- name: classifyAsset
	if type(p89) == "string" then
		local v91 = string.match(p89, "^[Rr][Bb][Xx][Aa][Ss][Ss][Ee][Tt]://(.+)$")
		if v91 then
			local v92 = string.gsub(string.gsub(v91, "\\", "/"), "^/+", "")
			local v93, v94 = string.match(v92, "^([^/]+)/(.+)$")
			if v93 then
				v92 = v93
			else
				local v95 = string.match(string.lower(v92), "%.(%w+)$")
				if v95 and p90.media[v95] then
					if p90.knownFiles[string.lower(v92)] then
						return 5, "(root)", v92
					elseif p90.strict then
						return 4, "(root)", v92
					else
						return nil
					end
				end
				v94 = ""
			end
			local v96 = string.lower(v92)
			if not p90.allowed[v96] then
				local v97 = string.lower(string.match(v94, "([^/]+)$") or v94)
				if p90.knownFiles[v97] then
					return 5, v92, v94
				end
			end
			if string.match(v96, "^{?%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x}?$") then
				return 1, v92, v94
			elseif p90.suspicious[v96] then
				return 2, v92, v94
			elseif p90.strict and not p90.allowed[v96] then
				return 3, v92, v94
			else
				return nil
			end
		else
			return nil
		end
	else
		return nil
	end
end
local function v_u_133(p99) -- name: createBatch
	-- upvalues: (copy) v_u_88, (copy) v_u_85, (copy) v_u_98, (copy) v_u_4
	local v_u_100 = v_u_88(p99)
	local v_u_101 = v_u_85(p99)
	if not (v_u_100 or v_u_101) then
		return nil
	end
	local v_u_102 = {}
	local v_u_103 = {}
	local v_u_104 = {}
	local v_u_105 = {}
	return {
		["add"] = function(p106) -- name: add
			-- upvalues: (copy) v_u_101, (copy) v_u_104, (copy) v_u_105, (copy) v_u_100, (ref) v_u_98, (copy) v_u_102, (copy) v_u_103
			if v_u_101 then
				local v107
				if type(p106) == "string" then
					v107 = string.match(p106, "[?&]id=(%d+)") or string.match(p106, "^rbxassetid://(%d+)")
				else
					v107 = nil
				end
				if v107 then
					v107 = v_u_101[v107]
				end
				if v107 and not v_u_104[v107] then
					v_u_104[v107] = p106
					v_u_105[#v_u_105 + 1] = v107
				end
			end
			if v_u_100 then
				local v108, v109, v110 = v_u_98(p106, v_u_100)
				if v108 then
					local v111 = string.lower(v109)
					local v112 = v_u_102[v111]
					if not v112 then
						v112 = {
							["kind"] = v108,
							["folder"] = v109,
							["files"] = {},
							["seen"] = {}
						}
						v_u_102[v111] = v112
						v_u_103[#v_u_103 + 1] = v111
					end
					if v110 ~= "" and not v112.seen[v110] then
						v112.seen[v110] = true
						v112.files[#v112.files + 1] = v110
					end
				end
			else
				return
			end
		end,
		["flush"] = function(p113, p114) -- name: flush
			-- upvalues: (copy) v_u_105, (copy) v_u_104, (ref) v_u_4, (copy) v_u_103, (copy) v_u_102, (copy) v_u_100
			for _, v115 in ipairs(v_u_105) do
				local v116 = v_u_104[v115]
				local v117 = ("CoreGui notification\nicon %s"):format((string.sub(v116, 1, 120)))
				p113[#p113 + 1] = {
					v_u_4.CODES.FPRINT,
					v115,
					v117,
					"FP:" .. v115
				}
			end
			for _, v118 in ipairs(v_u_103) do
				local v119 = v_u_102[v118]
				local v120 = table.create
				local v121 = #v119.files
				local v122 = v_u_100.maxFiles
				local v123 = v120((math.min(v121, v122)))
				local v124 = #v119.files
				local v125 = v_u_100.maxFiles
				for v126 = 1, math.min(v124, v125) do
					v123[v126] = v119.files[v126]
				end
				local v127 = ("%s\n%s\n%d\n%s"):format(p114, v119.folder, #v119.files, table.concat(v123, "|"))
				local v128 = #p113 + 1
				local v129 = {}
				local v130 = v_u_4.CODES.CASSET
				local v131 = v119.kind
				local v132 = v_u_4.EXTRA_MAX
				__set_list(v129, 1, {v130, v131, string.sub(v127, 1, v132), "CA:" .. v118})
				p113[v128] = v129
			end
		end
	}
end
local function v_u_142(p134, p135, p136, p137) -- name: scanCustomAssets
	-- upvalues: (copy) v_u_133, (copy) v_u_3
	local v_u_138 = v_u_133(p136)
	if v_u_138 and #p134 ~= 0 then
		local v139 = v_u_3.PreloadAsync
		local v140 = v_u_3
		pcall(v139, v140, p134, function(p141)
			-- upvalues: (copy) v_u_138
			v_u_138.add(p141)
		end)
		v_u_138.flush(p137, p135)
	end
end
local function v_u_148(p143) -- name: buildAssetSet
	local v144 = p143.Detections.KnownGuiAssets
	if not (v144 and v144.Enabled) then
		return nil
	end
	local v145 = {}
	for v146, v147 in ipairs(v144.AssetIds) do
		v145[tostring(v147)] = v146
	end
	return v145, v144.AssetIds
end
function v5.scanGui(p149, p150) -- name: scanGui
	-- upvalues: (copy) v_u_148, (copy) v_u_1, (copy) v_u_4
	local v151 = {}
	local v152 = v_u_148(p150)
	if not v152 then
		return v151
	end
	local v153 = v_u_1.LocalPlayer
	if v153 then
		v153 = v153:FindFirstChildOfClass("PlayerGui")
	end
	if not v153 then
		return v151
	end
	for _, v154 in ipairs(v153:GetDescendants()) do
		if not (v154:IsA("ImageLabel") or v154:IsA("ImageButton")) then
			continue
		end
		v151[#v151 + 1] = v154
		local v155 = v154.Image
		local v156
		if type(v155) == "string" then
			v156 = string.match(v155, "%d%d%d+") or nil
		else
			v156 = nil
		end
		if v156 then
			v156 = v152[v156]
		end
		if not v156 then
			continue
		end
		p149[#p149 + 1] = { v_u_4.CODES.ASSET, v156 }
	end
	return v151
end
function v5.scanCache(p157, p158) -- name: scanCache
	-- upvalues: (copy) v_u_148, (copy) v_u_3, (copy) v_u_4
	local v159, v160 = v_u_148(p158)
	if v159 then
		for v161, v162 in ipairs(v160) do
			local v163 = v_u_3.GetAssetFetchStatus
			local v164 = v_u_3
			local v165 = "rbxassetid://" .. v162
			local v166, v167 = pcall(v163, v164, v165)
			if not v166 or v167 ~= Enum.AssetFetchStatus.Success then
				continue
			end
			p157[#p157 + 1] = { v_u_4.CODES.ASSET, v161 }
		end
	end
end
function v5.unified(p168, p_u_169, p170, p171) -- name: unified
	-- upvalues: (copy) v_u_148, (copy) v_u_133, (copy) v_u_3, (copy) v_u_4
	local v_u_172 = v_u_148(p170)
	local v_u_173 = v_u_133(p170)
	if (v_u_172 or v_u_173) and #p168 ~= 0 then
		local v174 = v_u_3.PreloadAsync
		local v175 = v_u_3
		local function v178(p176)
			-- upvalues: (copy) v_u_172, (copy) p_u_169, (ref) v_u_4, (copy) v_u_173
			if v_u_172 then
				local v177
				if type(p176) == "string" then
					v177 = string.match(p176, "%d%d%d+") or nil
				else
					v177 = nil
				end
				if v177 then
					v177 = v_u_172[v177]
				end
				if v177 then
					p_u_169[#p_u_169 + 1] = { v_u_4.CODES.ASSET, v177 }
				end
			end
			if v_u_173 then
				v_u_173.add(p176)
			end
		end
		pcall(v174, v175, p168, v178)
		if v_u_173 then
			v_u_173.flush(p_u_169, p171 or "PreloadAsync_UnifiedScan")
		end
	end
end
function v5.playerGuiRoots() -- name: playerGuiRoots
	-- upvalues: (copy) v_u_1
	local v179 = v_u_1.LocalPlayer
	if v179 then
		v179 = v179:FindFirstChildOfClass("PlayerGui")
	end
	return v179 and { v179 } or {}
end
function v5.deepRoots() -- name: deepRoots
	-- upvalues: (ref) v_u_9
	return v_u_9 and { game, v_u_9 } or { game }
end
function v5.start(p_u_180, p_u_181, p182) -- name: start
	-- upvalues: (copy) v_u_71, (copy) v_u_4, (copy) v_u_1, (copy) v_u_11, (copy) v_u_77, (ref) v_u_9, (copy) v_u_142
	local v183 = p_u_181.Detections
	local v184 = v183.GuiFingerprint
	if v184 and v184.Enabled ~= false then
		task.spawn(v_u_71, p_u_180, v184, p182)
	else
		task.spawn(function()
			-- upvalues: (ref) v_u_4
			while true do
				v_u_4.beat(5)
				task.wait(3)
			end
		end)
	end
	local v_u_185 = v183.ClientMover
	local v186 = v_u_185 and v_u_185.Enabled and v_u_1.LocalPlayer
	if v186 then
		local function v191(p_u_187) -- name: hook
			-- upvalues: (copy) v_u_185, (ref) v_u_11, (ref) v_u_77, (copy) p_u_180, (ref) v_u_4
			if v_u_185.CheckMovers ~= false then
				p_u_187.DescendantAdded:Connect(function(p_u_188)
					-- upvalues: (ref) v_u_11, (ref) v_u_185, (copy) p_u_187, (ref) v_u_77, (ref) p_u_180, (ref) v_u_4
					if v_u_11[p_u_188.ClassName] then
						task.delay(v_u_185.VerifyDelay or 0, function()
							-- upvalues: (copy) p_u_188, (ref) p_u_187, (ref) v_u_77, (ref) p_u_180, (ref) v_u_4
							if p_u_188.Parent and p_u_188:IsDescendantOf(p_u_187) then
								local v189 = v_u_77(p_u_188, p_u_187)
								local v190 = ("%s\n%s\n%s"):format(p_u_188.ClassName, v189, p_u_188.Name)
								p_u_180(v_u_4.CODES.MOVER, 1, v190, ("MV:%s:%s:%d"):format(v189, p_u_188.ClassName, os.clock() // 10))
							end
						end)
					end
				end)
			end
		end
		if v186.Character then
			local v_u_192 = v186.Character
			if v_u_185.CheckMovers ~= false then
				v_u_192.DescendantAdded:Connect(function(p_u_193)
					-- upvalues: (ref) v_u_11, (copy) v_u_185, (copy) v_u_192, (ref) v_u_77, (copy) p_u_180, (ref) v_u_4
					if v_u_11[p_u_193.ClassName] then
						task.delay(v_u_185.VerifyDelay or 0, function()
							-- upvalues: (copy) p_u_193, (ref) v_u_192, (ref) v_u_77, (ref) p_u_180, (ref) v_u_4
							if p_u_193.Parent and p_u_193:IsDescendantOf(v_u_192) then
								local v194 = v_u_77(p_u_193, v_u_192)
								local v195 = ("%s\n%s\n%s"):format(p_u_193.ClassName, v194, p_u_193.Name)
								p_u_180(v_u_4.CODES.MOVER, 1, v195, ("MV:%s:%s:%d"):format(v194, p_u_193.ClassName, os.clock() // 10))
							end
						end)
					end
				end)
			end
		end
		v186.CharacterAdded:Connect(v191)
	end
	local v_u_196 = v183.CustomAsset
	local v_u_197 = v_u_196 and (v_u_196.ScanInterval or 3) or 3
	task.spawn(function()
		-- upvalues: (copy) p_u_181, (ref) v_u_4, (ref) v_u_9, (copy) v_u_196, (ref) v_u_142, (copy) p_u_180, (copy) v_u_197
		task.wait(p_u_181.StartupDelay or 3)
		local v198 = false
		local v_u_199 = "PreloadAsync_CoreScan[Startup]"
		while true do
			v_u_4.beat(4)
			if v_u_9 and (not v198 and (v_u_196 and v_u_196.Enabled ~= false)) then
				local v_u_200 = true
				task.spawn(function()
					-- upvalues: (ref) v_u_142, (ref) v_u_9, (copy) v_u_199, (ref) p_u_181, (ref) p_u_180, (ref) v_u_200
					local v201 = {}
					local v202 = v_u_142
					local v203 = { v_u_9 }
					local v204 = v_u_199
					local v205 = p_u_181
					pcall(v202, v203, v204, v205, v201)
					for _, v206 in ipairs(v201) do
						p_u_180(v206[1], v206[2], v206[3], v206[4])
					end
					v_u_200 = false
				end)
				v198 = v_u_200
			end
			local v207 = v_u_197
			task.wait((math.max(v207, 2)))
			v_u_199 = "PreloadAsync_CoreScan[Periodic]"
		end
	end)
end
return table.freeze(v5)