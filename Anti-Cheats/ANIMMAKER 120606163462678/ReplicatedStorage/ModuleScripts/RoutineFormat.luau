-- Path: ReplicatedStorage.Game.Codec.RoutineFormat
local v1 = table.freeze
local v2 = {}
table.insert(v2, v1({
	["id"] = 1,
	["name"] = "Move",
	["sig"] = "rr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 2,
	["name"] = "LoadK",
	["sig"] = "rk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 3,
	["name"] = "LoadNil",
	["sig"] = "r",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 4,
	["name"] = "Add",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 5,
	["name"] = "Sub",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 6,
	["name"] = "Mul",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 7,
	["name"] = "Div",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 8,
	["name"] = "Mod",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 9,
	["name"] = "IDiv",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 10,
	["name"] = "AddK",
	["sig"] = "rrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 11,
	["name"] = "SubK",
	["sig"] = "rrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 12,
	["name"] = "MulK",
	["sig"] = "rrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 13,
	["name"] = "ModK",
	["sig"] = "rrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 14,
	["name"] = "Xor",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 15,
	["name"] = "And",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 16,
	["name"] = "Or",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 17,
	["name"] = "Shl",
	["sig"] = "rri",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 18,
	["name"] = "Shr",
	["sig"] = "rri",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 19,
	["name"] = "Rol",
	["sig"] = "rri",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 20,
	["name"] = "XorK",
	["sig"] = "rrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 21,
	["name"] = "AndK",
	["sig"] = "rrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 22,
	["name"] = "Eq",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 23,
	["name"] = "Lt",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 24,
	["name"] = "Le",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 25,
	["name"] = "EqK",
	["sig"] = "rrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 26,
	["name"] = "Not",
	["sig"] = "rr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 27,
	["name"] = "Abs",
	["sig"] = "rr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 28,
	["name"] = "Concat",
	["sig"] = "rrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 29,
	["name"] = "Len",
	["sig"] = "rr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 30,
	["name"] = "Call0",
	["sig"] = "rh",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 31,
	["name"] = "Call1",
	["sig"] = "rhr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 32,
	["name"] = "Call2",
	["sig"] = "rhrr",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 33,
	["name"] = "CallN",
	["sig"] = "rhri",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 34,
	["name"] = "Load",
	["sig"] = "rs",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 35,
	["name"] = "Store",
	["sig"] = "sr",
	["w"] = ""
}))
table.insert(v2, v1({
	["id"] = 36,
	["name"] = "If",
	["sig"] = "rbb",
	["w"] = ""
}))
table.insert(v2, v1({
	["id"] = 37,
	["name"] = "Each",
	["sig"] = "rbrr",
	["w"] = "34"
}))
table.insert(v2, v1({
	["id"] = 38,
	["name"] = "Ret",
	["sig"] = "rr",
	["w"] = ""
}))
table.insert(v2, v1({
	["id"] = 39,
	["name"] = "RetK",
	["sig"] = "k",
	["w"] = ""
}))
table.insert(v2, v1({
	["id"] = 40,
	["name"] = "Break",
	["sig"] = "",
	["w"] = ""
}))
table.insert(v2, v1({
	["id"] = 41,
	["name"] = "NewList",
	["sig"] = "r",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 42,
	["name"] = "Push",
	["sig"] = "rr",
	["w"] = ""
}))
table.insert(v2, v1({
	["id"] = 43,
	["name"] = "Join",
	["sig"] = "rrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 44,
	["name"] = "Call2K",
	["sig"] = "rhrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 60,
	["name"] = "SumStep",
	["sig"] = "rrrkk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 61,
	["name"] = "XorRol",
	["sig"] = "rrri",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 62,
	["name"] = "AddRol",
	["sig"] = "rrri",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 63,
	["name"] = "GetEqK",
	["sig"] = "rhrkk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 64,
	["name"] = "AttrEqK",
	["sig"] = "rhrkk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 65,
	["name"] = "IfNotRetK",
	["sig"] = "rk",
	["w"] = ""
}))
table.insert(v2, v1({
	["id"] = 66,
	["name"] = "IfRetK",
	["sig"] = "rk",
	["w"] = ""
}))
table.insert(v2, v1({
	["id"] = 67,
	["name"] = "Call1EqK",
	["sig"] = "rhrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 68,
	["name"] = "GetTextPush",
	["sig"] = "rhhrk",
	["w"] = ""
}))
table.insert(v2, v1({
	["id"] = 69,
	["name"] = "Near",
	["sig"] = "rrrk",
	["w"] = "1"
}))
table.insert(v2, v1({
	["id"] = 70,
	["name"] = "TypeIsK",
	["sig"] = "rhrk",
	["w"] = "1"
}))
local v3 = {}
local v4 = {}
for _, v5 in v2 do
	local v6 = v5.id
	local v7 = v5.name
	local v8 = v5.id
	v3[v6] = v5
	v4[v7] = v8
end
local v9 = v1({
	[0] = v1({ v1({}) }),
	[1] = v1({ v1({ 1 }) }),
	[2] = v1({ v1({ 1, 2 }), v1({ 2, 1 }) }),
	[3] = v1({
		v1({ 1, 2, 3 }),
		v1({ 1, 3, 2 }),
		v1({ 2, 1, 3 }),
		v1({ 2, 3, 1 }),
		v1({ 3, 1, 2 }),
		v1({ 3, 2, 1 })
	})
})
return v1({
	["Moves"] = nil,
	["ById"] = nil,
	["ByName"] = nil,
	["Fused"] = 60,
	["Width"] = nil,
	["Orders"] = nil,
	["At"] = nil,
	["Caps"] = nil,
	["Code"] = 251,
	["Note"] = 252,
	["Fault"] = -1,
	["Slots"] = nil,
	["Tags"] = nil,
	["Props"] = nil,
	["Moves"] = v1(v2),
	["ById"] = v1(v3),
	["ByName"] = v1(v4),
	["Width"] = v1({
		["r"] = 1,
		["k"] = 2,
		["h"] = 1,
		["b"] = 2,
		["i"] = 1,
		["s"] = 1
	}),
	["Orders"] = v9,
	["At"] = v1({
		["Magic"] = 0,
		["Version"] = 2,
		["Regs"] = 3,
		["Keeps"] = 4,
		["Props"] = 5,
		["Consts"] = 6,
		["Blocks"] = 8,
		["Steps"] = 10,
		["Entries"] = 12,
		["Moves"] = 13,
		["Size"] = 14
	}),
	["Caps"] = v1({
		["Regs"] = 250,
		["Keeps"] = 64,
		["Props"] = 48,
		["Consts"] = 1024,
		["Blocks"] = 512,
		["Steps"] = 4096,
		["Entries"] = 8,
		["Inputs"] = 8,
		["Spread"] = 6,
		["Turn"] = 31,
		["Text"] = 4096
	}),
	["Slots"] = v1({
		["warm"] = 1,
		["echo"] = 2,
		["look1"] = 3,
		["look2"] = 4,
		["look3"] = 5
	}),
	["Tags"] = v1({
		["Number"] = 1,
		["String"] = 2,
		["True"] = 3,
		["False"] = 4
	}),
	["Props"] = v1({
		"get",
		"attr",
		"kids",
		"tagged",
		"isA",
		"within",
		"child",
		"ofClass",
		"whichIs",
		"fmt",
		"text",
		"kind",
		"sum",
		"material",
		"root",
		"clock",
		"serverNow",
		"find",
		"floor",
		"fold"
	})
})