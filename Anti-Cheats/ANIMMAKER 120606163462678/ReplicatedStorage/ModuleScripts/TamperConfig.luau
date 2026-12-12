-- Path: ReplicatedStorage.Game.Config.TamperConfig
local v1 = require("./LiveSigns")
local v2 = table.freeze
local v3 = {
	["Kinds"] = v2({
		"WalkSpeed",
		"Jump",
		"HipHeight",
		"Gravity",
		"Mover",
		"PanelState",
		"ExecutorGui",
		"Hooked",
		"TableCache",
		"Memory",
		"ForeignError",
		"Lighting",
		"PartCheck",
		"ExecGlobals",
		"UnknownGui",
		"RigCheck",
		"MapEdit",
		"ModuleCheck",
		"NewService",
		"CheatAsset",
		"CheatAssetEarly",
		"CheatOutput",
		"ForeignOutput",
		"ForeignBlank",
		"HiddenStay",
		"CustomAsset",
		"CallOdd",
		"DepthHook",
		"CharacterMark",
		"MenuText",
		"HiddenJump",
		"CoreYield",
		"MarkCheck",
		"WatchCut",
		"HitboxSize",
		"HiddenIcon",
		"ExecStrings",
		"ExecHook",
		"PathCost",
		"LogStamp",
		"GcTrap",
		"GcPeek",
		"RefSwap",
		"PreloadSpoof",
		"RefHeld",
		"LoopKill",
		"LoopEnd",
		"LoopStall",
		"LoopError",
		"ProxyPoison",
		"CallerFrame",
		"BlockedCall",
		"BlockedText",
		"IdleReflex",
		"IdleSilent",
		"Reading",
		"SignsOff"
	}),
	["Evidence"] = 120,
	["Limits"] = v2({
		["WalkSpeed"] = 12,
		["Slack"] = 0.05,
		["Spawn"] = nil,
		["HipSlack"] = 0.3,
		["GravitySlack"] = 0.5,
		["Spawn"] = v2({
			["WalkSpeed"] = 16,
			["Power"] = 50,
			["Height"] = 7.2
		})
	}),
	["GravityAttribute"] = "WorldGravity",
	["Beat"] = 2,
	["SignsWait"] = 20,
	["TokenLength"] = 64,
	["SealMax"] = 20000,
	["Pulse"] = v2({
		["Every"] = 10,
		["Grace"] = 3,
		["Need"] = 2
	}),
	["RemoteSeed"] = "lf-pulse",
	["NameLength"] = 12,
	["Movers"] = v2({
		"BodyMover",
		"LinearVelocity",
		"AlignPosition",
		"VectorForce",
		"AngularVelocity",
		"AlignOrientation",
		"LineForce",
		"Torque"
	}),
	["PanelState"] = v2({
		["Folder"] = "AdminPanel",
		["Values"] = nil,
		["Values"] = v2({
			v2({
				["Name"] = "GodMode",
				["Class"] = "BoolValue",
				["Value"] = false
			}),
			v2({
				["Name"] = "Noclip",
				["Class"] = "BoolValue",
				["Value"] = false
			}),
			v2({
				["Name"] = "WalkSpeedMultiplier",
				["Class"] = "NumberValue",
				["Value"] = 1
			}),
			v2({
				["Name"] = "InfiniteAmmo",
				["Class"] = "BoolValue",
				["Value"] = false
			})
		})
	})
}
local v4 = {
	["BadCalls"] = nil,
	["ExecGlobals"] = nil,
	["ExecMembers"] = nil,
	["DeadUrl"] = "lfprobe://x",
	["Errors"] = nil,
	["Memory"] = nil,
	["BadCalls"] = v2({
		"InstanceNew",
		"GetService",
		"FindFirstChild",
		"Index",
		"Method",
		"NewIndex",
		"Preload",
		"MemoryForTag"
	}),
	["ExecGlobals"] = v1.ExecGlobals,
	["ExecMembers"] = v1.ExecMembers,
	["Errors"] = v2({
		["Core"] = v2({ "CoreGui.", "CorePackages." }),
		["Ours"] = v2({
			"ReplicatedStorage.",
			"ReplicatedFirst.",
			"Players.",
			"StarterPlayer.",
			"StarterGui.",
			"Workspace.",
			"StarterPack.",
			"ServerScriptService.LethalCamFramework."
		})
	}),
	["Memory"] = v2({
		["Every"] = 0.5,
		["Baseline"] = 20,
		["Recent"] = 4,
		["SpawnQuiet"] = 60,
		["RespawnQuiet"] = 20,
		["GuiQuiet"] = 5,
		["StreamQuiet"] = 3,
		["StreamAdds"] = 100,
		["Gui"] = 2.5,
		["Lua"] = 30,
		["Measured"] = nil,
		["RecordEvery"] = 60,
		["Heap"] = 10,
		["Seen"] = nil,
		["Measured"] = v2({
			["Gui"] = 0.51,
			["Lua"] = 13.83
		}),
		["Seen"] = v2({
			["Normal"] = 3.94,
			["Cheat"] = 17.77
		})
	})
}
v3.Inject = v2(v4)
v3.ExecutorGuis = v2({
	"dex",
	"darkdex",
	"dexexplorer",
	"infiniteyield",
	"simplespy",
	"remotespy",
	"hydroxide",
	"cmdx",
	"fatesadmin",
	"owlhub",
	"unnamedesp",
	"turtlespy",
	"domainx",
	"rayfield",
	"silentiumhub",
	"winnercatgui",
	"startupegg",
	"blackhatredeem",
	"aimbotui",
	"aimbotgui",
	"volcanohalloween",
	"halloweenintro"
})
v3.OwnGuis = v2({
	["Settle"] = 3,
	["Max"] = 3,
	["Ours"] = nil,
	["Roblox"] = nil,
	["Ours"] = v2({
		"FocusLab",
		"PlayerHud",
		"GunHud",
		"ArsenalDeathView",
		"ArsenalFaceRedact",
		"ArsenalFirstPersonReticle",
		"ArsenalFirstPersonTouch",
		"ArsenalProjectorSight",
		"GunScreen",
		"LoadoutScreen",
		"EquipmentScreen",
		"OperatorScreen",
		"ArsenalPanel",
		"ArsenalSettings",
		"ArsenalSettingsTouch",
		"ArsenalSettingsSink",
		"ArsenalSettingsNotice",
		"ArsenalTouch",
		"DeathPanel",
		"KillerTag",
		"HeliCards",
		"HeliCaptions",
		"MatchHud",
		"MatchHudCard",
		"MatchHudPreview",
		"MenuFeed",
		"MenuScreen",
		"MenuCurtain",
		"MissionHud",
		"PartyPanel",
		"PartyInvite",
		"PartyPicker",
		"KitBackdrop",
		"Callouts",
		"DeployScreen",
		"Wound",
		"WeaponBloodWound",
		"LethalCamAllyCapture",
		"LethalCamNoFaceReveal",
		"LethalCamPeripheralResponse",
		"WeaponDamageOverlay",
		"LethalCamClientRuntime",
		"MobileHud",
		"SquadAlarmBanner",
		"SquadLearningBanner",
		"SquadMouseRelease",
		"LobbyHud",
		"AcWatch",
		"ClipFlag",
		"BodycamFootage",
		"RaidLives",
		"RaidRank",
		"RaidSpectate"
	}),
	["Roblox"] = v2({
		"TouchGui",
		"ProximityPrompts",
		"Freecam",
		"BubbleChat",
		"Chat"
	})
})
v3.Light = v2({
	["Attribute"] = "LightStamp",
	["Changed"] = "LightStampAt",
	["Settle"] = 6,
	["Every"] = 1,
	["Props"] = nil,
	["Atmosphere"] = nil,
	["Sky"] = nil,
	["Props"] = v2({
		"ClockTime",
		"Brightness",
		"FogEnd",
		"FogStart",
		"GlobalShadows",
		"Ambient",
		"OutdoorAmbient",
		"ExposureCompensation",
		"EnvironmentDiffuseScale",
		"EnvironmentSpecularScale"
	}),
	["Atmosphere"] = v2({
		"Density",
		"Haze",
		"Glare",
		"Offset"
	}),
	["Sky"] = v2({
		"SkyboxBk",
		"SkyboxDn",
		"SkyboxFt",
		"SkyboxLf",
		"SkyboxRt",
		"SkyboxUp",
		"SunTextureId",
		"MoonTextureId",
		"StarCount",
		"SunAngularSize",
		"MoonAngularSize"
	})
})
v3.Notice = v2({
	["Remote"] = "ChatNotice",
	["Text"] = "%s got banned for suspicion of cheating",
	["Color"] = "#FF5050"
})
v3.CacheParts = v2({
	["Seed"] = "lf-props",
	["Count"] = 6,
	["Depth"] = 40,
	["Spread"] = 30,
	["Material"] = "Slate",
	["Color"] = nil,
	["Reflectance"] = 0.05,
	["Color"] = v2({ 0.21, 0.37, 0.12 })
})
v3.RigPool = v2({
	["Seed"] = "lf-crowd",
	["Count"] = 0,
	["Depth"] = 60,
	["Offset"] = 40,
	["Spread"] = 8,
	["Marks"] = nil,
	["Marks"] = v2({ "Highlight", "GuiBase3d", "LayerCollector" })
})
v3.CharacterMarks = v2({
	["Classes"] = v2({ "Highlight", "BillboardGui", "GuiBase3d" }),
	["Own"] = v2({ "KillerHighlight", "KillerTag" })
})
v3.MapSeal = v2({
	["Tag"] = "MeshKey",
	["Attribute"] = "MeshKey",
	["CountAttribute"] = "MeshCount",
	["Count"] = 48,
	["Delay"] = 15,
	["Settle"] = 10
})
v3.ModuleCheck = v2({
	["Name"] = "AdminCommands",
	["Attribute"] = "Loaded"
})
v3.MenuText = v2({
	["Every"] = 5,
	["Need"] = 2,
	["Signs"] = nil,
	["Signs"] = v1.Words
})
v3.Hidden = v2({
	["Jump"] = 400,
	["Window"] = 120,
	["Hold"] = 2,
	["Settle"] = 30,
	["Stay"] = nil,
	["Stay"] = v2({
		["Rise"] = 750,
		["For"] = 60
	})
})
v3.Fleet = v2({
	["Settle"] = 90,
	["Every"] = 60
})
v3.CheatAssets = v2({
	["Max"] = 3,
	["Ids"] = nil,
	["Forms"] = nil,
	["Ids"] = v1.Images,
	["Forms"] = v2({ "rbxassetid://%s", "http://www.roblox.com/asset/?id=%s", "https://www.roblox.com/asset/?id=%s" })
})
v3.CustomAssets = v2({
	["First"] = 20,
	["Every"] = 60,
	["Alive"] = 120,
	["Folder"] = 32,
	["Poll"] = 1,
	["Window"] = 10,
	["Trigger"] = 300,
	["Gap"] = 30,
	["Quiet"] = 15,
	["Icons"] = 3,
	["Misses"] = 2
})
v3.Hitbox = v2({
	["Attribute"] = "PartSize",
	["Slack"] = 0.05,
	["Reach"] = 0.2,
	["Hold"] = 2,
	["Max"] = 3,
	["Parts"] = nil,
	["Parts"] = v2({
		"Head",
		"HumanoidRootPart",
		"Torso",
		"Left Arm",
		"Right Arm",
		"Left Leg",
		"Right Leg",
		"UpperTorso",
		"LowerTorso",
		"LeftUpperArm",
		"RightUpperArm",
		"LeftUpperLeg",
		"RightUpperLeg"
	})
})
v3.Output = v2({
	["Max"] = 3,
	["HistoryEvery"] = 15,
	["Ignore"] = nil,
	["Banners"] = nil,
	["Ignore"] = v2({ "infinite yield possible on" }),
	["Banners"] = v1.Banners
})
v3.Timing = v2({
	["Every"] = 10,
	["Calls"] = 2000,
	["Runs"] = 3,
	["Limit"] = 15
})
v3.Depth = v2({
	["Enabled"] = true,
	["Cap"] = 150,
	["Delay"] = 30,
	["Every"] = 120
})
v3.Debug = v2({
	["Build"] = "11-21g exec retries"
})
v3.PathCost = v2({
	["Start"] = 10,
	["Every"] = 15,
	["N"] = 20000,
	["Rounds"] = 5
})
v3.LogStamp = v2({
	["Every"] = 15,
	["Margin"] = 172800
})
v3.GcTrap = v2({
	["Every"] = 3,
	["Stall"] = 45
})
v3.LoopGuard = v2({
	["Slack"] = 120
})
v3.ProxyPoison = v2({
	["Every"] = 20
})
v3.CallerFrame = v2({
	["Every"] = 15
})
v3.BlockedCall = v2({
	["Every"] = 30
})
v3.IdleWatch = v2({
	["Window"] = 0.3,
	["Need"] = 2,
	["Silent"] = 180
})
v3.RefWatch = v2({
	["Every"] = 5
})
v3.RefCanary = v2({
	["Start"] = 30,
	["Every"] = 45,
	["Need"] = 2,
	["Spin"] = 20,
	["Baits"] = nil,
	["Baits"] = v2({
		"Teams",
		"TeleportService",
		"VirtualInputManager",
		"TextBoxService",
		"Selection",
		"ReplicatedFirst",
		"StarterPack",
		"TestService",
		"InsertService",
		"PhysicsService",
		"ProximityPromptService",
		"SocialService",
		"GroupService",
		"PolicyService",
		"AvatarEditorService",
		"BadgeService",
		"GamePassService",
		"VoiceChatService"
	})
})
v3.RefServices = v2({
	"Players",
	"Workspace",
	"ReplicatedStorage",
	"RunService",
	"UserInputService",
	"CoreGui",
	"StarterGui",
	"HttpService",
	"TweenService",
	"TextService",
	"ContentProvider",
	"Lighting",
	"LogService",
	"GuiService"
})
v3.ExecStrings = v2({
	["Start"] = 1,
	["Every"] = 1,
	["Settle"] = 20,
	["Need"] = 3,
	["Agree"] = 0.05,
	["MinBytes"] = 1000,
	["Tries"] = 6,
	["Reversed"] = nil,
	["Reversed"] = v1.ExecNames
})
v3.Services = v2({
	["Max"] = 4,
	["Ours"] = nil,
	["Ours"] = v2({
		"CollectionService",
		"ContentProvider",
		"ContextActionService",
		"Debris",
		"GamepadService",
		"GuiService",
		"HapticService",
		"HttpService",
		"Lighting",
		"LogService",
		"PathfindingService",
		"PhysicsService",
		"Players",
		"ProximityPromptService",
		"ReplicatedStorage",
		"RunService",
		"ScriptContext",
		"ServerScriptService",
		"SocialService",
		"SoundService",
		"StarterGui",
		"StarterPlayer",
		"Stats",
		"Teams",
		"TextChatService",
		"TextService",
		"TweenService",
		"UserGameSettings",
		"UserInputService",
		"Workspace",
		"VoiceChatInternal",
		"VoiceChatService",
		"UIDragDetectorService",
		"ExperienceNotificationService",
		"CreatorStoreService",
		"EncodingService",
		"GenericChallengeService",
		"GroupService",
		"ControllerService",
		"HSRDataContentProvider",
		"MemStorageService",
		"MeshContentProvider",
		"SolidModelContentProvider",
		"StylingService",
		"PluginManagementService",
		"ReflectionService",
		"RemoteCommandService",
		"UGCValidationService",
		"InstanceExtensionsService",
		"PackageService",
		"SpawnerService"
	})
})
return v2(v3)