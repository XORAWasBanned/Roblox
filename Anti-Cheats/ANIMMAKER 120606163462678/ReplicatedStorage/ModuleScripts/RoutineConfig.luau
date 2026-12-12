-- Path: ReplicatedStorage.Game.Config.RoutineConfig
local v1 = table.freeze
return v1({
	["Seed"] = "lf-steps",
	["NameLength"] = 12,
	["Version"] = 1,
	["MaxBytes"] = 32768,
	["ChunkBytes"] = 8192,
	["Budget"] = 0.001,
	["EachMax"] = 4096,
	["Every"] = 64,
	["Up"] = nil,
	["Down"] = nil,
	["Fail"] = nil,
	["Up"] = v1({
		["Hi"] = 0,
		["Ready"] = 1,
		["Echo"] = 2,
		["Fail"] = 3
	}),
	["Down"] = v1({
		["Seed"] = 1,
		["Part"] = 2,
		["Cue"] = 3
	}),
	["Fail"] = v1({
		["Sum"] = 1,
		["Shape"] = 2,
		["Build"] = 3
	})
})