-- Path: StarterPlayer.StarterPlayerScripts.TamperClient
local v1 = require("@game/ReplicatedStorage/Game/Config/MatchConfig")
if game.PlaceId == v1.PlaceId then
	local v_u_2 = game:GetService("Players")
	local v_u_3 = game:GetService("ReplicatedStorage")
	local v_u_4 = game:GetService("RunService")
	local v5 = game:GetService("ScriptContext")
	local v_u_6 = game:GetService("ContentProvider")
	local v_u_7 = game:GetService("Lighting")
	local v_u_8 = game:GetService("LogService")
	local v_u_9 = game:GetService("Stats")
	local v_u_10 = game:GetService("StarterGui")
	local v_u_11 = game:GetService("GuiService")
	local v_u_12 = game:GetService("TextChatService")
	local v_u_13 = require("@game/ReplicatedStorage/Arsenal/Config/LethalCamNames")
	local v_u_14 = require("@game/ReplicatedStorage/Game/SceneKit/SceneName")
	local v15 = require("@game/ReplicatedStorage/Game/Client/Runtime/TableCache")
	local v16 = require("@game/ReplicatedStorage/Game/Client/Runtime/InjectErrors")
	local v17 = require("@game/ReplicatedStorage/Game/Client/Runtime/InjectMemory")
	local v18 = require("@game/ReplicatedStorage/Game/Client/Runtime/AssetWatch")
	local v19 = require("@game/ReplicatedStorage/Game/Client/Runtime/RigPool")
	local v20 = require("@game/ReplicatedStorage/Game/Client/Runtime/ModuleCache")
	local v21 = require("@game/ReplicatedStorage/Game/Client/Runtime/CallTiming")
	local v22 = require("@game/ReplicatedStorage/Game/Client/Runtime/CharacterMarks")
	local v23 = require("@game/ReplicatedStorage/Game/Client/Runtime/CustomAssetWatch")
	local v24 = require("@game/ReplicatedStorage/Game/Client/Runtime/DepthProbe")
	local v25 = require("@game/ReplicatedStorage/Game/Client/Runtime/GuiWatch")
	local v26 = require("@game/ReplicatedStorage/Game/Client/Runtime/HiddenCount")
	local v27 = require("@game/ReplicatedStorage/Game/Client/Runtime/InjectSensor")
	local v_u_28 = require("@game/ReplicatedStorage/Game/Client/Runtime/KickNotice")
	local v29 = require("@game/ReplicatedStorage/Game/Client/Runtime/MenuText")
	local v30 = require("@game/ReplicatedStorage/Game/Client/Runtime/OutputWatch")
	local v31 = require("@game/ReplicatedStorage/Game/Client/Runtime/ServiceWatch")
	local v32 = require("@game/ReplicatedStorage/Game/Client/Runtime/TamperBeat")
	local v_u_33 = require("@game/ReplicatedStorage/Game/Config/TamperConfig")
	local v34 = require("@game/ReplicatedStorage/Game/Client/Runtime/TamperSensor")
	local v35 = require("@game/ReplicatedStorage/Game/Client/Runtime/WorldScan")
	local v_u_36 = require("@game/ReplicatedStorage/Arsenal/RealBody").Claim()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	local v_u_37 = v_u_2.LocalPlayer
	local v_u_38 = Enum.DeveloperMemoryTag
	local v_u_39 = nil
	task.spawn(function()
		-- upvalues: (copy) v_u_3, (copy) v_u_33, (ref) v_u_39, (copy) v_u_28, (copy) v_u_12, (copy) v_u_10
		local v40 = v_u_3:WaitForChild(v_u_33.Notice.Remote, 1000000000)
		if v40 ~= nil and v40:IsA("RemoteEvent") then
			v_u_39 = v_u_28.new({
				["event"] = v40.OnClientEvent,
				["shared"] = v_u_33,
				["channel"] = function() -- name: channel
					-- upvalues: (ref) v_u_12
					local v41 = v_u_12:FindFirstChild("TextChannels")
					if v41 then
						v41 = v41:FindFirstChild("RBXGeneral")
					end
					return v41
				end,
				["legacy"] = function(p_u_42, p_u_43) -- name: legacy
					-- upvalues: (ref) v_u_10
					local function v44()
						-- upvalues: (ref) v_u_10, (copy) p_u_42, (copy) p_u_43
						v_u_10:SetCore("ChatMakeSystemMessage", {
							["Text"] = p_u_42,
							["Color"] = p_u_43
						})
					end
					pcall(v44)
				end
			})
		end
	end)
	local v_u_45 = v_u_3:WaitForChild(v_u_14.FromSeed(v_u_14.ServerSeed(game.JobId) .. v_u_33.RemoteSeed, v_u_33.NameLength), 1000000000)
	if v_u_45 ~= nil and v_u_45:IsA("RemoteEvent") then
		local v_u_46 = require("@game/ReplicatedStorage/Game/Config/LiveSigns")
		local v_u_47 = nil
		local v_u_48 = nil
		local v_u_51 = v_u_45.OnClientEvent:Connect(function(p49)
			-- upvalues: (ref) v_u_47, (ref) v_u_48, (copy) v_u_46
			if type(p49) == "string" then
				v_u_47 = p49
				if v_u_48 then
					v_u_48(p49)
					return
				end
			elseif type(p49) == "table" then
				local v50 = p49.lfSigns
				if type(v50) == "table" then
					v_u_46.Fill(p49.lfSigns)
				end
			end
		end)
		local v52 = os.clock()
		local v53 = v_u_47
		local v_u_54 = v_u_39
		while not v_u_46.Filled() and os.clock() - v52 < v_u_33.SignsWait do
			task.wait(0.1)
		end
		local v55 = v_u_3:WaitForChild(v_u_33.PanelState.Folder, 30)
		local v56 = v_u_37:WaitForChild("PlayerGui", 1000000000)
		local function v_u_57() end
		local function v58() -- name: urgent
			-- upvalues: (ref) v_u_57
			v_u_57()
		end
		local v_u_59 = v34.new({
			["player"] = v_u_37,
			["world"] = workspace,
			["gui"] = v56,
			["panelRef"] = v55,
			["shared"] = v_u_33,
			["dead"] = function() -- name: dead
				-- upvalues: (copy) v_u_37, (copy) v_u_13
				return v_u_37:GetAttribute(v_u_13.Attributes.Dead) == true
			end,
			["urgent"] = v58
		})
		v_u_14.FromSeed(v_u_14.ServerSeed(game.JobId) .. v_u_33.CacheParts.Seed, v_u_33.NameLength)
		local v_u_60 = v_u_33.RigPool
		local v_u_61 = v_u_14.ServerSeed(game.JobId) .. v_u_60.Seed
		local v_u_65 = v19.new({
			["parent"] = workspace,
			["make"] = Instance.new,
			["shared"] = v_u_33,
			["name"] = function(p62) -- name: name
				-- upvalues: (copy) v_u_14, (copy) v_u_61
				return v_u_14.FromSeed(v_u_61 .. p62, 10)
			end,
			["at"] = function() -- name: at
				-- upvalues: (copy) v_u_60
				local v63 = workspace.FallenPartsDestroyHeight + v_u_60.Depth
				local v64 = v_u_60.Offset
				return Vector3.new(0, v63, v64)
			end
		})
		local v_u_68 = v21.new({
			["clock"] = os.clock,
			["shared"] = v_u_33,
			["calls"] = {
				["namecall"] = function() -- name: namecall
					game:GetService("Workspace")
				end,
				["index"] = function() -- name: index
					local _ = game.PlaceId
				end,
				["ref"] = function() -- name: ref
					local v66 = game
					local v67 = game
					rawequal(v66, v67)
				end
			}
		})
		local v72 = v24.new({
			["clock"] = os.clock,
			["studio"] = function() -- name: studio
				-- upvalues: (copy) v_u_4
				return v_u_4:IsStudio()
			end,
			["shared"] = v_u_33,
			["calls"] = {
				["pcall"] = function(p69) -- name: pcall
					pcall(p69)
				end,
				["xpcall"] = function(p70) -- name: xpcall
					xpcall(p70, function(p71)
						return p71
					end)
				end
			}
		})
		local v77 = v26.new({
			["total"] = function() -- name: total
				-- upvalues: (copy) v_u_9
				return v_u_9.InstanceCount
			end,
			["clock"] = os.clock,
			["seen"] = function() -- name: seen
				return #game:GetDescendants()
			end,
			["added"] = game.DescendantAdded,
			["removing"] = game.DescendantRemoving,
			["shared"] = v_u_33,
			["paused"] = function() -- name: paused
				-- upvalues: (copy) v_u_10, (copy) v_u_11
				local function v73()
					-- upvalues: (ref) v_u_10
					return v_u_10:GetCore("DevConsoleVisible")
				end
				local v74, v75 = pcall(v73)
				local v76 = v_u_11.MenuIsOpen
				if v76 then
					v74 = v76
				elseif v74 then
					v74 = v75 == true
				end
				return v74
			end
		})
		local v78 = require("@game/ReplicatedStorage/Game/Client/Runtime/LoopGuard").new({
			["shared"] = v_u_33,
			["spawn"] = task.spawn,
			["wait"] = task.wait,
			["status"] = coroutine.status,
			["running"] = coroutine.running,
			["clock"] = os.clock
		})
		local v80 = v35.new({
			["root"] = workspace,
			["gui"] = v56,
			["seed"] = v_u_14.ServerSeed(game.JobId) .. "lf-probe",
			["name"] = function(p79) -- name: name
				-- upvalues: (copy) v_u_14, (copy) v_u_33
				return v_u_14.FromSeed(p79, v_u_33.NameLength)
			end
		})
		local v82 = v22.new({
			["added"] = v78.Signal(game.DescendantAdded, "marks"),
			["shared"] = v_u_33,
			["urgent"] = v58,
			["isPlayer"] = function(p81) -- name: isPlayer
				-- upvalues: (copy) v_u_2
				return v_u_2:GetPlayerFromCharacter(p81) ~= nil
			end,
			["existing"] = function() -- name: existing
				return game:GetDescendants()
			end,
			["clock"] = os.clock,
			["make"] = v80.Make,
			["put"] = v80.Put,
			["remove"] = v80.Remove,
			["rescan"] = v80.Rescan
		})
		local v_u_87 = v23.new({
			["shared"] = v_u_33,
			["urgent"] = v58,
			["spawn"] = v78.Spawn("assets"),
			["wait"] = v78.Wait,
			["canary"] = function() -- name: canary
				-- upvalues: (copy) v_u_14, (copy) v_u_33
				local v83 = ("rbxasset://textures/ui/GuiImagePlaceholder.png?lf=%*"):format((math.random(100000000, 900000000)))
				local v_u_84 = Instance.new("ImageLabel")
				v_u_84.Name = v_u_14.FromSeed(v83, v_u_33.NameLength)
				v_u_84.Image = v83
				v_u_84.Parent = workspace.CurrentCamera
				return v83, function()
					-- upvalues: (copy) v_u_84
					v_u_84:Destroy()
				end
			end,
			["preload"] = function(p85) -- name: preload
				-- upvalues: (copy) v_u_6
				v_u_6:PreloadAsync({ game }, p85)
			end,
			["count"] = v77.Last,
			["clock"] = os.clock,
			["idle"] = function() -- name: idle
				-- upvalues: (copy) v_u_37, (copy) v_u_13
				local v86 = v_u_37.Character
				if v86 then
					v86 = v_u_37.Character:FindFirstChildOfClass("Humanoid")
				end
				return (v86 == nil or v86.Health <= 0) and true or v_u_37:GetAttribute(v_u_13.Attributes.Dead) == true
			end
		})
		local v_u_88 = {}
		local function v91(p89, p90) -- name: keep
			-- upvalues: (copy) v_u_88
			v_u_88[p89] = p90
			return p90
		end
		local v_u_117 = {
			v_u_65,
			v_u_68,
			v72,
			v82,
			v77,
			v29.new({
				["gui"] = v56,
				["shared"] = v_u_33,
				["clock"] = os.clock
			}),
			v25.new({
				["gui"] = v56,
				["starter"] = v_u_10,
				["shared"] = v_u_33,
				["clock"] = os.clock
			}),
			v20.new({
				["shared"] = v_u_33,
				["find"] = function() -- name: find
					-- upvalues: (copy) v_u_3, (copy) v_u_33
					return v_u_3:FindFirstChild(v_u_33.ModuleCheck.Name)
				end
			}),
			v31.new({
				["root"] = game,
				["shared"] = v_u_33
			}),
			v_u_87,
			v91("pc", require("@game/ReplicatedStorage/Game/Client/Runtime/PathCost").new({
				["shared"] = v_u_33,
				["spawn"] = v78.Spawn("PathCost"),
				["wait"] = v78.Wait,
				["clock"] = os.clock
			})),
			require("@game/ReplicatedStorage/Game/Client/Runtime/RefWatch").new({
				["shared"] = v_u_33,
				["spawn"] = v78.Spawn("RefWatch"),
				["wait"] = v78.Wait,
				["fetch"] = (function()
					-- upvalues: (copy) v_u_2, (copy) v_u_33
					local v92 = {
						["LocalPlayer"] = function() -- name: LocalPlayer
							-- upvalues: (ref) v_u_2
							return v_u_2.LocalPlayer
						end
					}
					for _, v_u_93 in v_u_33.RefServices do
						v92[v_u_93] = function()
							-- upvalues: (copy) v_u_93
							return game:GetService(v_u_93)
						end
					end
					return v92
				end)(),
				["agree"] = (function()
					-- upvalues: (copy) v_u_33
					local v94 = {
						["WorkspaceGlobal"] = { function()
								return game:GetService("Workspace")
							end, function()
								return workspace
							end }
					}
					for _, v_u_95 in v_u_33.RefServices do
						v94[v_u_95] = { function()
								-- upvalues: (copy) v_u_95
								return game:GetService(v_u_95)
							end, function()
								-- upvalues: (copy) v_u_95
								return game:FindService(v_u_95)
							end }
					end
					return v94
				end)()
			}),
			require("@game/ReplicatedStorage/Game/Client/Runtime/RefCanary").new({
				["shared"] = v_u_33,
				["spawn"] = v78.Spawn("RefCanary"),
				["wait"] = v78.Wait,
				["get"] = function(p96) -- name: get
					return game:FindService(p96)
				end,
				["settle"] = function(p97) -- name: settle
					-- upvalues: (copy) v_u_33
					local v98 = require("@game/ReplicatedStorage/Game/Client/Runtime/RefCanary").Sentinel
					local v99 = os.clock()
					while p97[v98] ~= nil and os.clock() - v99 < v_u_33.RefCanary.Spin do
						for _ = 1, 200 do
							table.create(64, 0)
						end
						task.wait()
					end
					return p97[v98] == nil
				end
			}),
			require("@game/ReplicatedStorage/Game/Client/Runtime/LogStamp").new({
				["shared"] = v_u_33,
				["now"] = os.time,
				["history"] = function() -- name: history
					-- upvalues: (copy) v_u_8
					return v_u_8:GetLogHistory()
				end,
				["spawn"] = v78.Spawn("LogStamp"),
				["wait"] = v78.Wait
			}),
			v91("es", require("@game/ReplicatedStorage/Game/Client/Runtime/ExecStrings").new({
				["shared"] = v_u_33,
				["spawn"] = v78.Spawn("ExecStrings"),
				["churn"] = function() -- name: churn
					for _ = 1, 200 do
						table.create(64, 0)
					end
				end,
				["wait"] = v78.Wait,
				["clock"] = os.clock,
				["kb"] = function() -- name: kb
					local v100 = collectgarbage("count")
					return math.floor(v100)
				end
			})),
			require("@game/ReplicatedStorage/Game/Client/Runtime/HitboxWatch").new({
				["shared"] = v_u_33,
				["bodies"] = function() -- name: bodies
					-- upvalues: (copy) v_u_65, (copy) v_u_2, (copy) v_u_36, (copy) v_u_37, (copy) v_u_13
					local v101 = v_u_65.Rigs()
					for _, v102 in v_u_2:GetPlayers() do
						local v103 = v_u_36.Of(v102)
						local v104
						if v103 then
							v104 = v103:FindFirstChildOfClass("Humanoid")
						else
							v104 = v103
						end
						if v102 == v_u_37 or (not v104 or (v104.Health <= 0 or v102:GetAttribute(v_u_13.Attributes.Dead) == true)) then
							continue
						end
						table.insert(v101, v103)
					end
					return v101
				end
			}),
			v18.new({
				["shared"] = v_u_33,
				["urgent"] = v58,
				["changed"] = function(p105) -- name: changed
					-- upvalues: (copy) v_u_6
					return v_u_6:GetAssetFetchStatusChangedSignal((("rbxassetid://%*"):format(p105)))
				end,
				["status"] = function(p_u_106) -- name: status
					-- upvalues: (copy) v_u_33, (copy) v_u_6
					local v107 = "None"
					for _, v_u_108 in v_u_33.CheatAssets.Forms do
						local function v109()
							-- upvalues: (ref) v_u_6, (copy) v_u_108, (copy) p_u_106
							return v_u_6:GetAssetFetchStatus(string.format(v_u_108, p_u_106))
						end
						local v110, v111 = pcall(v109)
						if not v110 or typeof(v111) ~= "EnumItem" then
							continue
						end
						if v111.Name == "Success" then
							return "Success"
						end
						if v107 ~= "None" then
							continue
						end
						v107 = v111.Name
					end
					return v107
				end
			}),
			v30.new({
				["shared"] = v_u_33,
				["out"] = v78.Signal(v_u_8.MessageOut, "output"),
				["urgent"] = v58,
				["clock"] = os.clock,
				["names"] = function() -- name: names
					-- upvalues: (copy) v_u_2
					local v112 = {}
					for _, v113 in v_u_2:GetPlayers() do
						local v114 = v113.Name
						table.insert(v112, v114)
						local v115 = v113.DisplayName
						table.insert(v112, v115)
					end
					return v112
				end,
				["history"] = function() -- name: history
					-- upvalues: (copy) v_u_8
					return v_u_8:GetLogHistory()
				end,
				["isError"] = function(p116) -- name: isError
					return p116 == Enum.MessageType.MessageError
				end
			})
		}
		local v_u_118 = v_u_33.Inject.DeadUrl
		local v_u_119 = {}
		local v_u_129 = v27.new({
			["info"] = debug.info,
			["env"] = getfenv(0),
			["globals"] = v_u_33.Inject.ExecGlobals,
			["core"] = {
				["setmetatable"] = setmetatable,
				["getmetatable"] = getmetatable,
				["pcall"] = pcall,
				["xpcall"] = xpcall
			},
			["root"] = game,
			["members"] = v_u_4:IsStudio() and {} or v_u_33.Inject.ExecMembers,
			["make"] = Instance.new,
			["answers"] = {
				["HttpGetAsync"] = {
					["namecall"] = function() -- name: namecall
						-- upvalues: (copy) v_u_118
						return game:HttpGetAsync(v_u_118)
					end,
					["dot"] = function() -- name: dot
						-- upvalues: (copy) v_u_118
						return game.HttpGetAsync(game, v_u_118)
					end
				},
				["HttpPostAsync"] = {
					["namecall"] = function() -- name: namecall
						-- upvalues: (copy) v_u_118
						return game:HttpPostAsync(v_u_118, "")
					end,
					["dot"] = function() -- name: dot
						-- upvalues: (copy) v_u_118
						return game.HttpPostAsync(game, v_u_118, "")
					end
				}
			},
			["cacheRef"] = v15.new({
				["tables"] = {
					["_G"] = _G,
					["shared"] = shared
				},
				["urgent"] = v58
			}),
			["fleet"] = require("@game/ReplicatedStorage/Game/Client/Runtime/FleetPrint").new({
				["shared"] = v_u_33,
				["clock"] = os.clock,
				["heap"] = function() -- name: heap
					-- upvalues: (copy) v_u_9, (copy) v_u_38
					local function v120()
						-- upvalues: (ref) v_u_9, (ref) v_u_38
						if v_u_9.MemoryTrackingEnabled then
							return v_u_9:GetMemoryUsageMbForTag(v_u_38.LuaHeap)
						else
							return nil
						end
					end
					local v121, v122 = pcall(v120)
					return v121 and v122 and v122 or collectgarbage("count") / 1024
				end,
				["hidden"] = v77.Last,
				["assets"] = v_u_87.Walked,
				["busy"] = v_u_87.Busy,
				["touch"] = function() -- name: touch
					local v123 = game:GetService("UserInputService")
					local v124 = v123.TouchEnabled
					if v124 then
						v124 = not v123.KeyboardEnabled
					end
					return v124
				end
			}),
			["errors"] = v16.new({
				["errors"] = v5.Error,
				["root"] = game,
				["shared"] = v_u_33,
				["kind"] = typeof,
				["urgent"] = v58
			}),
			["memory"] = v17.new({
				["heartbeat"] = v_u_4.Heartbeat,
				["gui"] = v56,
				["world"] = workspace,
				["player"] = v_u_37,
				["shared"] = v_u_33,
				["clock"] = os.clock,
				["tracking"] = function() -- name: tracking
					-- upvalues: (copy) v_u_9
					return v_u_9.MemoryTrackingEnabled
				end,
				["heap"] = function() -- name: heap
					return collectgarbage("count") / 1024
				end,
				["busy"] = v_u_87.Busy,
				["read"] = function() -- name: read
					-- upvalues: (copy) v_u_9, (copy) v_u_38
					return v_u_9:GetMemoryUsageMbForTag(v_u_38.Gui), v_u_9:GetMemoryUsageMbForTag(v_u_38.Script), v_u_9:GetMemoryUsageMbForTag(v_u_38.LuaHeap)
				end
			}),
			["hooks"] = {
				["GetService"] = game.GetService,
				["FindFirstChild"] = game.FindFirstChild,
				["WaitForChild"] = game.WaitForChild,
				["InstanceNew"] = Instance.new,
				["FireServer"] = v_u_45.FireServer,
				["Kick"] = v_u_37.Kick,
				["newproxy"] = newproxy,
				["collectgarbage"] = collectgarbage,
				["gcinfo"] = gcinfo,
				["PreloadAsync"] = v_u_6.PreloadAsync,
				["MemoryForTag"] = v_u_9.GetMemoryUsageMbForTag,
				["MemoryTotal"] = v_u_9.GetTotalMemoryUsageMb
			},
			["calls"] = {
				["InstanceNew"] = function() -- name: InstanceNew
					Instance.new("LfNotAClass")
				end,
				["GetService"] = function() -- name: GetService
					game:GetService("LfNotAService")
				end,
				["FindFirstChild"] = function() -- name: FindFirstChild
					game:FindFirstChild(nil)
				end,
				["Index"] = function() -- name: Index
					return game.LfNoSuchMember
				end,
				["Method"] = function() -- name: Method
					game:LfNoSuchMethod()
				end,
				["NewIndex"] = function() -- name: NewIndex
					game.LfNoSuchMember = 1
				end,
				["Preload"] = function() -- name: Preload
					-- upvalues: (copy) v_u_6
					v_u_6:PreloadAsync({ 123 })
				end,
				["MemoryForTag"] = function() -- name: MemoryForTag
					-- upvalues: (copy) v_u_9
					v_u_9:GetMemoryUsageMbForTag("LfNotATag")
				end
			},
			["refuses"] = {
				["MemoryForTag"] = function() -- name: MemoryForTag
					-- upvalues: (copy) v_u_9
					v_u_9:GetMemoryUsageMbForTag("LfNotATag")
				end,
				["MemoryForTagDot"] = function() -- name: MemoryForTagDot
					-- upvalues: (copy) v_u_9
					v_u_9.GetMemoryUsageMbForTag(v_u_9, "LfNotATag")
				end
			},
			["plain"] = {
				["Children"] = function() -- name: Children
					return game:GetChildren()
				end,
				["Players"] = function() -- name: Players
					-- upvalues: (copy) v_u_2
					return v_u_2:GetPlayers()
				end,
				["History"] = function() -- name: History
					-- upvalues: (copy) v_u_8
					return v_u_8:GetLogHistory()
				end,
				["WorldKids"] = function() -- name: WorldKids
					return workspace:GetChildren()
				end
			},
			["verbatim"] = {
				["key"] = ("lf:%*: p%*"):format(math.random(1, 9), (math.random(1000, 9999))),
				["calls"] = {
					["Index"] = function(p125) -- name: Index
						local _ = game[p125]
					end,
					["NewIndex"] = function(p126) -- name: NewIndex
						game[p126] = 1
					end,
					["Namecall"] = function(p127) -- name: Namecall
						game:GetPropertyChangedSignal(p127)
					end,
					["Dot"] = function(p128) -- name: Dot
						game.GetPropertyChangedSignal(game, p128)
					end
				}
			}
		})
		local v_u_165 = v32.new({
			["heartbeat"] = v_u_4.Heartbeat,
			["shared"] = v_u_33,
			["collect"] = function() -- name: collect
				-- upvalues: (copy) v_u_59, (copy) v_u_117, (copy) v_u_88, (copy) v_u_46, (copy) v_u_129, (copy) v_u_119, (copy) v_u_87, (copy) v_u_68
				local v130 = v_u_59.Collect
				local v131, v132 = pcall(v130)
				local v133 = (not v131 or type(v132) ~= "table") and {} or v132
				local v134 = {}
				for _, v135 in v_u_117 do
					local v136 = v135.Check
					local v137, v138, v139 = pcall(v136)
					if not v137 or type(v138) ~= "string" then
						continue
					end
					table.insert(v133, v138)
					if type(v139) ~= "string" then
						continue
					end
					v134[v138] = v139
				end
				local v140 = {}
				for v141, v142 in v_u_88 do
					local v143 = v142.Take
					local v144, v145 = pcall(v143)
					if not v144 or (type(v145) ~= "table" or #v145 <= 0) then
						continue
					end
					local v146 = {}
					for _, v147 in v145 do
						local v148 = string.format
						table.insert(v146, v148("%.2f", v147))
					end
					local v149 = ("%* %*"):format(v141, (table.concat(v146, " ")))
					table.insert(v140, v149)
				end
				local v150 = ("sg %*"):format((v_u_46.Count()))
				table.insert(v140, v150)
				table.insert(v133, "Reading")
				v134.Reading = table.concat(v140, "|")
				local v151 = v_u_129.Collect
				local v152, v153, v154, v155, v156 = pcall(v151)
				if not v152 then
					if not next(v134) then
						v134 = nil
					end
					return v133, v134, nil
				end
				for _, v157 in v153 do
					table.insert(v133, v157)
				end
				for v158, v159 in type(v154) ~= "table" and {} or v154 do
					v134[v158] = v159
				end
				for _, v160 in v133 do
					if v160 == "Reading" or v_u_119[v160] then
						continue
					end
					v_u_119[v160] = true
					local v161 = v_u_87.Suspect
					pcall(v161)
				end
				if type(v155) == "table" then
					local v162, v163 = v_u_68.Take()
					table.insert(v155, v162)
					table.insert(v155, v163)
				end
				return v133, v134, v155, v156
			end,
			["send"] = function(p164) -- name: send
				-- upvalues: (copy) v_u_45
				v_u_45:FireServer(p164)
			end
		})
		v_u_57 = v_u_165.Soon
		v_u_48 = v_u_165.Token
		if v53 then
			v_u_165.Token(v53)
		end
		local v168 = require(game.ReplicatedStorage.Game.Client.Runtime.GcTrap).new({
			["shared"] = v_u_33,
			["info"] = debug.info,
			["isfrozen"] = table.isfrozen,
			["status"] = coroutine.status,
			["spawn"] = v78.Spawn("GcTrap"),
			["wait"] = v78.Wait,
			["clock"] = os.clock,
			["random"] = function(p166, p167) -- name: random
				return Random.new():NextInteger(p166, p167)
			end
		})
		local v_u_169 = Instance.new("RemoteEvent")
		local v_u_170 = Instance.new("RemoteFunction")
		local v171 = game:GetService("UserInputService")
		local v172 = require("@game/ReplicatedStorage/Game/Client/Runtime/ProxyPoison").new
		local v176 = {
			["shared"] = v_u_33,
			["make"] = newproxy,
			["meta"] = getmetatable,
			["info"] = debug.info,
			["clock"] = os.clock,
			["calls"] = {
				["FireServer"] = function(p173) -- name: FireServer
					-- upvalues: (copy) v_u_169
					v_u_169.FireServer(p173, p173)
				end,
				["InvokeServer"] = function(p174) -- name: InvokeServer
					-- upvalues: (copy) v_u_170
					v_u_170.InvokeServer(p174, p174)
				end,
				["GetLogHistory"] = function(p175) -- name: GetLogHistory
					-- upvalues: (copy) v_u_8
					v_u_8.GetLogHistory(p175)
				end
			},
			["grab"] = {
				["Namecall"] = function() -- name: Namecall
					game:LfNoSuchMethodPP()
				end,
				["Index"] = function() -- name: Index
					local _ = game.LfNoSuchMemberPP
				end
			}
		}
		table.insert(v_u_117, v172(v176))
		local v177 = require("@game/ReplicatedStorage/Game/Client/Runtime/CallerFrame").new
		local v178 = {
			["shared"] = v_u_33,
			["info"] = debug.info,
			["clock"] = os.clock,
			["refs"] = {
				["pcall"] = pcall,
				["sort"] = table.sort,
				["gsub"] = string.gsub
			}
		}
		table.insert(v_u_117, v177(v178))
		local v179 = require("@game/ReplicatedStorage/Game/Client/Runtime/BlockedCall").new
		local v180 = {
			["shared"] = v_u_33,
			["clock"] = os.clock,
			["calls"] = {
				["GetErrorMessage"] = function() -- name: GetErrorMessage
					-- upvalues: (copy) v_u_11
					return v_u_11:GetErrorMessage()
				end,
				["RequestInternal"] = function() -- name: RequestInternal
					return game:GetService("HttpService"):RequestInternal({
						["Url"] = "http://127.0.0.1/"
					})
				end,
				["GetRobuxBalance"] = function() -- name: GetRobuxBalance
					return game:GetService("MarketplaceService"):GetRobuxBalance()
				end,
				["GetAsync"] = function() -- name: GetAsync
					return game:GetService("HttpRbxApiService"):GetAsync("http://127.0.0.1/")
				end
			}
		}
		table.insert(v_u_117, v179(v180))
		local v181 = require("@game/ReplicatedStorage/Game/Client/Runtime/IdleWatch").new
		local v182 = {
			["shared"] = v_u_33,
			["clock"] = os.clock,
			["idled"] = v78.Signal(v_u_37.Idled, "idle"),
			["began"] = v78.Signal(v171.InputBegan, "idle"),
			["changed"] = v78.Signal(v171.InputChanged, "idle"),
			["focused"] = v78.Signal(v171.WindowFocused, "idle"),
			["unfocused"] = v78.Signal(v171.WindowFocusReleased, "idle"),
			["menu"] = function() -- name: menu
				-- upvalues: (copy) v_u_11
				return v_u_11.MenuIsOpen
			end
		}
		table.insert(v_u_117, v181(v182))
		local v183 = game:FindService("NetworkClient")
		local v184
		if v183 then
			v184 = require("@game/ReplicatedStorage/Game/Client/Runtime/LeaveWipe").new({
				["removed"] = v78.Signal(v183.ChildRemoved, "leave"),
				["clearTerrain"] = function() -- name: clearTerrain
					workspace.Terrain:Clear()
				end,
				["targets"] = function() -- name: targets
					-- upvalues: (copy) v_u_37, (copy) v_u_3, (copy) v_u_7, (copy) v_u_10
					local v185 = require("@game/ReplicatedStorage/Game/Client/Runtime/LeaveWipe")
					local v186 = v_u_37:FindFirstChildOfClass("PlayerGui")
					local v187 = v_u_37:FindFirstChildOfClass("PlayerScripts")
					local v188 = v185.Children({
						workspace,
						v_u_3,
						v_u_7,
						game:GetService("ReplicatedFirst"),
						v_u_10
					}, {
						[workspace.CurrentCamera] = true,
						[workspace.Terrain] = true
					})
					for _, v189 in v185.Children({ v186, v187 }, {}) do
						table.insert(v188, v189)
					end
					return v188
				end
			})
		else
			v184 = nil
		end
		table.insert(v_u_117, v78)
		for v190, v191 in v_u_117 do
			v168.Guard(v191, (("watch%*"):format(v190)))
		end
		if v184 then
			v168.Guard(v184, "leaveWipe")
		end
		for v192, v193 in {
			["sensor"] = v_u_59,
			["inject"] = v_u_129,
			["beat"] = v_u_165,
			["TamperBeat"] = v32,
			["TamperSensor"] = v34,
			["InjectSensor"] = v27
		} do
			v168.Guard(v193, v192)
		end
		table.insert(v_u_117, v168)
		script.Destroying:Connect(function()
			-- upvalues: (copy) v_u_51, (copy) v_u_165, (copy) v_u_129, (copy) v_u_59, (ref) v_u_54, (copy) v_u_117
			v_u_51:Disconnect()
			v_u_165.Destroy()
			v_u_129.Destroy()
			v_u_59.Destroy()
			if v_u_54 then
				v_u_54.Destroy()
			end
			for _, v194 in v_u_117 do
				v194.Destroy()
			end
		end)
	end
else
	return
end