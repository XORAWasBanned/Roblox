local v_u_1 = game:GetService("ContentProvider")
local v_u_2 = game:GetService("Lighting")
local v_u_3 = game:GetService("Players")
local v_u_4 = game:GetService("ReplicatedStorage")
local v5 = game:GetService("RunService")
local v_u_6 = v_u_3.LocalPlayer:WaitForChild("PlayerGui")
local v7 = v_u_4:WaitForChild("AntiCheat")
local v_u_8 = require(v7:WaitForChild("AssetDetectorConfig"))
local v_u_9 = require(v7:WaitForChild("AssetContentNormalizer"))
if v_u_8.Enabled then
	local v10 = v_u_4:WaitForChild("Events", 30)
	if v10 then
		local v_u_11 = v10:WaitForChild(v_u_8.RemoteNames.Observation, 30)
		local v12 = v10:WaitForChild(v_u_8.RemoteNames.HeartbeatChallenge, 30)
		local v_u_13 = v10:WaitForChild(v_u_8.RemoteNames.HeartbeatResponse, 30)
		if v_u_11 and (v12 and v_u_13) then
			local v_u_14 = Random.new()
			local v_u_15 = {}
			local v_u_16 = 0
			local v_u_17 = setmetatable({}, {
				["__mode"] = "k"
			})
			local v_u_18 = {}
			local function v_u_23(p19) -- name: shouldIgnoreInstance
				-- upvalues: (copy) v_u_8, (copy) v_u_3
				if v_u_8.IgnoredClasses[p19.ClassName] == true then
					return true
				end
				for _, v20 in ipairs(v_u_3:GetPlayers()) do
					local v21 = v20.Character
					if v21 and p19:IsDescendantOf(v21) then
						return true
					end
				end
				local v22 = p19.Parent
				while v22 do
					if v_u_8.IgnoredClasses[v22.ClassName] == true or v_u_8.IgnoredContainers[v22.Name] == true then
						return true
					end
					v22 = v22.Parent
				end
				return false
			end
			local function v_u_41(p24, p25, p26, p27, p28) -- name: reportContent
				-- upvalues: (copy) v_u_9, (copy) v_u_8, (ref) v_u_15, (ref) v_u_16, (copy) v_u_11
				if type(p24) == "string" then
					local v29 = v_u_9.Normalize(p24)
					if v29.Category == "Empty" then
						return
					else
						local v30 = v29.OriginalContent
						if v_u_9.IsIgnoredByPrefix(v30, v_u_8.IgnoredContentPrefixes) then
							return
						else
							local v31 = os.clock()
							local v32 = v29.NormalizedContent
							local v33 = v_u_15[v32]
							if not v33 or v31 - v33 >= v_u_8.ClientReportCooldown then
								if not v33 then
									v_u_16 = v_u_16 + 1
									if v_u_16 > v_u_8.ClientMaxUniqueReports then
										v_u_15 = {}
										v_u_16 = 1
									end
								end
								v_u_15[v32] = v31
								if v_u_8.EnableClientImageDebugPrint then
									local v34 = print
									local v35 = string.format
									local v36 = v29.Category
									local v37 = v29.AssetId
									v34(v35("[AssetDetectorClient] Image/content observed source=%s container=%s class=%s property=%s category=%s assetId=%s content=%s", p25, p28, p26, p27, v36, tostring(v37), v29.OriginalContent))
								end
								local v_u_38 = {
									["Content"] = v29.OriginalContent,
									["AssetId"] = v29.AssetId,
									["Category"] = v29.Category,
									["Source"] = p25,
									["InstanceClass"] = p26,
									["PropertyName"] = p27
								}
								if #p28 > 64 then
									p28 = p28:sub(1, 64)
								end
								v_u_38.ContainerName = p28
								local v39, v40 = pcall(function()
									return workspace:GetServerTimeNow()
								end)
								if not v39 or type(v40) ~= "number" then
									v40 = os.clock()
								end
								v_u_38.ClientTimestamp = v40
								pcall(function()
									-- upvalues: (ref) v_u_11, (copy) v_u_38
									v_u_11:FireServer(v_u_38)
								end)
							end
						end
					end
				else
					return
				end
			end
			local function v_u_64(p_u_42, p43, p_u_44) -- name: watchInstance
				-- upvalues: (copy) v_u_17, (copy) v_u_23, (copy) v_u_8, (copy) v_u_41
				if v_u_17[p_u_42] or v_u_23(p_u_42) then
					return
				else
					local v45 = v_u_8.ImagePropertiesByClass[p_u_42.ClassName]
					if v45 then
						local v46 = {}
						v_u_17[p_u_42] = v46
						for _, v_u_47 in ipairs(v45) do
							local v48, v49 = pcall(function()
								-- upvalues: (copy) p_u_42, (copy) v_u_47
								return p_u_42[v_u_47]
							end)
							if v48 then
								v_u_41(v49, p43, p_u_42.ClassName, v_u_47, p_u_44)
							end
							local v50, v51 = pcall(function()
								-- upvalues: (copy) p_u_42, (copy) v_u_47
								return p_u_42:GetPropertyChangedSignal(v_u_47)
							end)
							if v50 then
								local function v57()
									-- upvalues: (copy) p_u_42, (copy) v_u_47, (copy) p_u_44, (ref) v_u_41
									local v_u_52 = p_u_42
									local v_u_53 = v_u_47
									local v54 = p_u_44
									local v55, v56 = pcall(function()
										-- upvalues: (copy) v_u_52, (copy) v_u_53
										return v_u_52[v_u_53]
									end)
									if v55 then
										v_u_41(v56, "PropertyChanged", v_u_52.ClassName, v_u_53, v54)
									end
								end
								table.insert(v46, v51:Connect(v57))
							end
						end
						local v58, v59 = pcall(function()
							-- upvalues: (copy) p_u_42
							return p_u_42.Destroying
						end)
						if v58 then
							local function v63()
								-- upvalues: (copy) p_u_42, (ref) v_u_17
								local v60 = p_u_42
								local v61 = v_u_17[v60]
								if v61 then
									for _, v62 in ipairs(v61) do
										v62:Disconnect()
									end
									v_u_17[v60] = nil
								end
							end
							table.insert(v46, v59:Connect(v63))
						end
					end
				end
			end
			local function v_u_75(p_u_65, p_u_66, p67) -- name: scanContainer
				-- upvalues: (copy) v_u_64, (copy) v_u_18
				v_u_64(p_u_65, p67, p_u_66)
				local v68, v69 = pcall(function()
					-- upvalues: (copy) p_u_65
					return p_u_65:GetDescendants()
				end)
				if v68 then
					for _, v70 in ipairs(v69) do
						v_u_64(v70, p67, p_u_66)
					end
				else
					print("[AssetDetectorClient] Unable to scan " .. p_u_66)
				end
				local v72, v73 = pcall(function()
					-- upvalues: (copy) p_u_65, (ref) v_u_64, (copy) p_u_66
					return p_u_65.DescendantAdded:Connect(function(p71)
						-- upvalues: (ref) v_u_64, (ref) p_u_66
						v_u_64(p71, "DescendantAdded", p_u_66)
					end)
				end)
				if v72 then
					local v74 = v_u_18
					table.insert(v74, v73)
				end
			end
			local function v_u_81() -- name: getConfiguredContainers
				-- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_2, (copy) v_u_4
				local v76 = {}
				if v_u_8.EnablePlayerGuiMonitoring then
					local v77 = {
						["Instance"] = nil,
						["Name"] = "PlayerGui",
						["Instance"] = v_u_6
					}
					table.insert(v76, v77)
				end
				if v_u_8.EnableWorkspaceMonitoring then
					local v78 = {
						["Instance"] = nil,
						["Name"] = "Workspace",
						["Instance"] = workspace
					}
					table.insert(v76, v78)
				end
				if v_u_8.EnableLightingMonitoring then
					local v79 = {
						["Instance"] = nil,
						["Name"] = "Lighting",
						["Instance"] = v_u_2
					}
					table.insert(v76, v79)
				end
				if v_u_8.EnableReplicatedStorageMonitoring then
					local v80 = {
						["Instance"] = nil,
						["Name"] = "ReplicatedStorage",
						["Instance"] = v_u_4
					}
					table.insert(v76, v80)
				end
				return v76
			end
			local function v_u_87() -- name: getPreloadContainers
				-- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_2, (copy) v_u_4
				local v82 = {}
				if v_u_8.EnablePreloadPlayerGuiScanning and v_u_8.EnablePlayerGuiMonitoring then
					local v83 = {
						["Instance"] = nil,
						["Name"] = "PlayerGui",
						["Instance"] = v_u_6
					}
					table.insert(v82, v83)
				end
				if v_u_8.EnablePreloadWorkspaceScanning and v_u_8.EnableWorkspaceMonitoring then
					local v84 = {
						["Instance"] = nil,
						["Name"] = "Workspace",
						["Instance"] = workspace
					}
					table.insert(v82, v84)
				end
				if v_u_8.EnablePreloadLightingScanning and v_u_8.EnableLightingMonitoring then
					local v85 = {
						["Instance"] = nil,
						["Name"] = "Lighting",
						["Instance"] = v_u_2
					}
					table.insert(v82, v85)
				end
				if v_u_8.EnablePreloadReplicatedStorageScanning and v_u_8.EnableReplicatedStorageMonitoring then
					local v86 = {
						["Instance"] = nil,
						["Name"] = "ReplicatedStorage",
						["Instance"] = v_u_4
					}
					table.insert(v82, v86)
				end
				return v82
			end
			local function v_u_93(p_u_88, p89) -- name: sweepContainerImages
				-- upvalues: (copy) v_u_64
				local v90, v91 = pcall(function()
					-- upvalues: (copy) p_u_88
					return p_u_88:GetDescendants()
				end)
				if v90 then
					for _, v92 in ipairs(v91) do
						v_u_64(v92, "InitialScan", p89)
					end
				else
					print("[AssetDetectorClient] Unable to read descendants for " .. p89 .. ": " .. tostring(v91))
				end
			end
			v12.OnClientEvent:Connect(function(p94)
				-- upvalues: (copy) v_u_14, (copy) v_u_13
				if type(p94) == "table" then
					local v_u_95 = p94.Sequence
					local v_u_96 = p94.Token
					if type(v_u_95) == "number" and type(v_u_96) == "string" then
						task.delay(v_u_14:NextNumber(0.08, 0.25), function()
							-- upvalues: (ref) v_u_13, (copy) v_u_95, (copy) v_u_96
							pcall(function()
								-- upvalues: (ref) v_u_13, (ref) v_u_95, (ref) v_u_96
								local v97 = v_u_13
								local v98 = {
									["Sequence"] = v_u_95,
									["Token"] = v_u_96
								}
								local v99, v100 = pcall(function()
									return workspace:GetServerTimeNow()
								end)
								if not v99 or type(v100) ~= "number" then
									v100 = os.clock()
								end
								v98.ClientTime = v100
								v97:FireServer(v98)
							end)
						end)
					end
				else
					return
				end
			end);
			(function() -- name: startContainerMonitoring
				-- upvalues: (copy) v_u_81, (copy) v_u_75
				for _, v101 in ipairs((v_u_81())) do
					v_u_75(v101.Instance, v101.Name, "InitialScan")
				end
			end)()
			if v_u_8.EnableFastGuiImageSweep then
				task.spawn(function()
					-- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_93
					while v_u_8.Enabled do
						local v102 = ipairs
						local v103 = {}
						if v_u_8.EnablePlayerGuiMonitoring then
							local v104 = {
								["Instance"] = nil,
								["Name"] = "PlayerGui",
								["Instance"] = v_u_6
							}
							table.insert(v103, v104)
						end
						for _, v105 in v102(v103) do
							v_u_93(v105.Instance, v105.Name)
						end
						task.wait(v_u_8.FastGuiImageSweepInterval)
					end
				end)
			end
			if v_u_8.EnableImageContainerDiagnostics then
				task.spawn(function()
					-- upvalues: (copy) v_u_8, (copy) v_u_6
					local v106 = os.clock()
					while v_u_8.Enabled and os.clock() - v106 <= v_u_8.ImageContainerDiagnosticDuration do
						local v107 = ipairs
						local v108 = {}
						if v_u_8.EnablePlayerGuiMonitoring then
							local v109 = {
								["Instance"] = nil,
								["Name"] = "PlayerGui",
								["Instance"] = v_u_6
							}
							table.insert(v108, v109)
						end
						for _, v_u_110 in v107(v108) do
							local v111, v112 = pcall(function()
								-- upvalues: (copy) v_u_110
								return v_u_110.Instance:GetDescendants()
							end)
							if v111 then
								local v113 = print
								local v114 = string.format
								local v115 = v_u_110.Name
								local v116 = #v112
								local v117 = 0
								local v118 = "[AssetDetectorClient] Image diagnostic container=%s descendants=%d imageBearing=%d"
								for _, v119 in ipairs(v112) do
									if v_u_8.ImagePropertiesByClass[v119.ClassName] then
										v117 = v117 + 1
									end
								end
								v113(v114(v118, v115, v116, v117))
							else
								print("[AssetDetectorClient] Image diagnostic failed for " .. v_u_110.Name .. ": " .. tostring(v112))
							end
						end
						task.wait(v_u_8.ImageContainerDiagnosticInterval)
					end
				end)
			end
			if v_u_8.EnableRapidGuiPreloadScan then
				task.spawn(function()
					-- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_1, (copy) v_u_41
					local v120 = os.clock()
					local v121 = false
					while v_u_8.Enabled and os.clock() - v120 <= v_u_8.RapidGuiPreloadScanDuration do
						if not v121 then
							local v_u_122 = true
							task.spawn(function()
								-- upvalues: (ref) v_u_8, (ref) v_u_6, (ref) v_u_1, (ref) v_u_41, (ref) v_u_122
								local v123 = ipairs
								local v124 = {}
								if v_u_8.EnablePlayerGuiMonitoring then
									local v125 = {
										["Instance"] = nil,
										["Name"] = "PlayerGui",
										["Instance"] = v_u_6
									}
									table.insert(v124, v125)
								end
								for _, v126 in v123(v124) do
									local v_u_127 = v126.Instance
									local v_u_128 = v126.Name
									local v_u_129 = "RapidPreloadAsync"
									local v132, v133 = pcall(function()
										-- upvalues: (ref) v_u_1, (copy) v_u_127, (ref) v_u_8, (copy) v_u_128, (copy) v_u_129, (ref) v_u_41
										v_u_1:PreloadAsync({ v_u_127 }, function(p130, p131)
											-- upvalues: (ref) v_u_8, (ref) v_u_128, (ref) v_u_129, (ref) v_u_41
											if v_u_8.EnableClientImageDebugPrint then
												print("[AssetDetectorClient] ContentProvider callback container=" .. v_u_128 .. " property=" .. v_u_129 .. " status=" .. tostring(p131) .. " content=" .. tostring(p130))
											end
											v_u_41(p130, "PreloadAsync", "ContentProvider", v_u_129, v_u_128)
										end)
									end)
									if not v132 then
										print("[AssetDetectorClient] Preload scan unavailable for " .. v_u_128 .. ": " .. tostring(v133))
									end
									task.wait(0.05)
								end
								v_u_122 = false
							end)
							v121 = v_u_122
						end
						task.wait(v_u_8.RapidGuiPreloadScanInterval)
					end
				end)
			end
			if v_u_8.EnablePreloadScanning then
				task.spawn(function()
					-- upvalues: (copy) v_u_8, (copy) v_u_87, (copy) v_u_1, (copy) v_u_41, (copy) v_u_14
					task.wait(v_u_8.PreloadInitialDelay)
					while v_u_8.Enabled do
						for _, v134 in ipairs((v_u_87())) do
							local v_u_135 = v134.Instance
							local v_u_136 = v134.Name
							local v_u_137 = "PreloadAsync"
							local v140, v141 = pcall(function()
								-- upvalues: (ref) v_u_1, (copy) v_u_135, (ref) v_u_8, (copy) v_u_136, (copy) v_u_137, (ref) v_u_41
								v_u_1:PreloadAsync({ v_u_135 }, function(p138, p139)
									-- upvalues: (ref) v_u_8, (ref) v_u_136, (ref) v_u_137, (ref) v_u_41
									if v_u_8.EnableClientImageDebugPrint then
										print("[AssetDetectorClient] ContentProvider callback container=" .. v_u_136 .. " property=" .. v_u_137 .. " status=" .. tostring(p139) .. " content=" .. tostring(p138))
									end
									v_u_41(p138, "PreloadAsync", "ContentProvider", v_u_137, v_u_136)
								end)
							end)
							if not v140 then
								print("[AssetDetectorClient] Preload scan unavailable for " .. v_u_136 .. ": " .. tostring(v141))
							end
							task.wait(0.25)
						end
						task.wait(v_u_14:NextNumber(v_u_8.PreloadIntervalMin, v_u_8.PreloadIntervalMax))
					end
				end)
			end
			if v5:IsStudio() then
				print("[AssetDetectorClient] Running in Studio log-only mode unless server enforcement is explicitly enabled")
			end
		else
			warn("[AssetDetectorClient] Asset detector remotes unavailable; detector disabled on this client")
		end
	else
		warn("[AssetDetectorClient] ReplicatedStorage.Events was not created; detector disabled on this client")
		return
	end
else
	return
end
