-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Shared.u5
local v_u_1 = {
	["LEGACY_FOLDER"] = "Sideeye_ReplicatedStorage",
	["HANDSHAKE"] = 65535,
	["PROBE"] = 65534,
	["READY"] = 65533,
	["DONE"] = 255,
	["CODES"] = {
		["HB"] = 0,
		["SVC"] = 1,
		["ASSET"] = 2,
		["EXEC"] = 3,
		["TRAP"] = 4,
		["FOCUS"] = 5,
		["ENV"] = 6,
		["CON"] = 7,
		["HOOK"] = 8,
		["THREAD"] = 9,
		["SPY"] = 10,
		["LOG"] = 11,
		["CORE"] = 12,
		["STR"] = 13,
		["CTX"] = 14,
		["DBG"] = 15,
		["PRE"] = 16,
		["SPIKE"] = 17,
		["GUI"] = 18,
		["POISON"] = 19,
		["SELTRAP"] = 20,
		["CASSET"] = 21,
		["FPRINT"] = 22,
		["MOVER"] = 23,
		["HITBOX"] = 24,
		["INTEG"] = 25,
		["GUARD"] = 26,
		["META"] = 27,
		["AIMBOT"] = 28,
		["VOTE"] = 29
	},
	["EXTRA_MAX"] = 480,
	["SALT"] = {
		["HB"] = 10911,
		["DONE"] = 27957,
		["SEAL"] = 31803,
		["PROOF"] = 1064420057,
		["CHAN_FOLDER"] = 20947,
		["CHAN_REMOTE"] = 11927
	},
	["HS"] = {
		["SKEW"] = 30,
		["PACKET_SKEW"] = 45,
		["INBOUND_SKEW"] = 120,
		["SEQ_WINDOW"] = 4096,
		["NONCE_TTL"] = 15,
		["ZERO_GRACE"] = 10,
		["MAX_STRIKES"] = 3
	},
	["OVERHEAD"] = 16,
	["GLOBALS"] = {
		"pcall",
		"xpcall",
		"error",
		"assert",
		"rawget",
		"rawset",
		"rawequal",
		"tostring",
		"tonumber",
		"type",
		"typeof",
		"select",
		"setmetatable",
		"getmetatable",
		"next",
		"pairs",
		"ipairs",
		"require",
		"getfenv",
		"setfenv",
		"newproxy",
		"gcinfo",
		"collectgarbage",
		"unpack",
		"print",
		"warn"
	},
	["NATIVES"] = {
		"game.GetService",
		"game.FindService",
		"game.FindFirstChild",
		"game.IsA",
		"Instance.new",
		"RemoteEvent.FireServer",
		"RemoteFunction.InvokeServer",
		"task.spawn",
		"task.defer",
		"task.wait",
		"task.delay",
		"coroutine.wrap",
		"coroutine.create",
		"game.Destroy",
		"game.GetChildren",
		"game.GetDescendants",
		"game.FindFirstChildOfClass",
		"game.WaitForChild",
		"game.GetPropertyChangedSignal",
		"debug.traceback",
		"LogService.GetLogHistory",
		"Players.GetPlayers",
		"Stats.GetTotalMemoryUsageMb",
		"StarterGui.GetCore",
		"StarterGui.SetCore"
	}
}
local v_u_2 = {}
local v3 = os.clock()
v_u_2[1] = v3
v_u_2[2] = v3
v_u_2[3] = v3
v_u_2[4] = v3
v_u_2[5] = v3
v_u_2[6] = v3
v_u_2[7] = v3
v_u_2[8] = v3
v_u_2[9] = v3
v_u_2[10] = v3
v_u_2[11] = v3
v_u_2[12] = v3
v_u_2[13] = v3
v_u_2[14] = v3
v_u_2[15] = v3
v_u_2[16] = v3
function v_u_1.beat(p4) -- name: beat
	-- upvalues: (copy) v_u_2
	if type(p4) == "number" and (p4 == p4 and (p4 >= 1 and p4 <= 16)) then
		v_u_2[p4] = os.clock()
	end
end
function v_u_1.staleMask(p5) -- name: staleMask
	-- upvalues: (copy) v_u_2
	local v6 = (type(p5) ~= "number" or (p5 ~= p5 or (p5 <= 0 or not p5))) and 120 or p5
	local v7 = math.max(v6, 90)
	local v8 = os.clock()
	local v9 = 0
	for v10 = 1, 7 do
		local v11 = v_u_2[v10]
		if v11 and v7 >= v8 - v11 then
			continue
		end
		local v12 = bit32.lshift(1, v10)
		v9 = bit32.bor(v9, v12)
	end
	return v9
end
v_u_1.PROBES = { "__index", "__namecall", "__newindex" }
function v_u_1.mix(p13, p14, p15) -- name: mix
	local v16 = type(p13) == "number" and (p13 == p13 and math.abs(p13) ~= (1 / 0)) and (math.floor(p13) or 0) or 0
	local v17 = type(p14) == "number" and (p14 == p14 and math.abs(p14) ~= (1 / 0)) and (math.floor(p14) or 0) or 0
	local v18 = (type(p15) == "number" and (p15 == p15 and math.abs(p15) ~= (1 / 0)) and (math.floor(p15) or 0) or 0) % 4294967296
	local v19 = bit32.bxor(v18, 3332679571)
	for _, v20 in ipairs({ v16, v17 }) do
		local v21 = v20 % 4294967296
		local v22 = bit32.bxor(v19, v21) * 194229 % 4294967296
		v19 = bit32.lrotate(v22, 17)
	end
	local v23 = bit32.rshift(v19, 15)
	return bit32.bxor(v19, v23)
end
function v_u_1.hash(p24) -- name: hash
	local v25 = 758484428
	for v26 = 1, #p24 do
		local v27 = string.byte
		local v28 = bit32.bxor(v25, v27(p24, v26)) * 127957 % 4294967296
		v25 = bit32.lrotate(v28, 11)
	end
	return v25
end
local v_u_29 = bit32.band
local v_u_30 = bit32.bxor
local v_u_31 = bit32.bor
local v_u_32 = bit32.lrotate
local v_u_33 = bit32.lshift
local v_u_34 = bit32.rshift
local v_u_35 = {
	2050789861,
	527107282,
	3361614487,
	886567264,
	2601413690,
	1386338548,
	3863575324,
	230925702
}
local v_u_36 = game:GetService("Workspace")
function v_u_1.now() -- name: now
	-- upvalues: (copy) v_u_36
	local v37 = v_u_36.GetServerTimeNow
	local v38 = v_u_36
	local v39, v40 = pcall(v37, v38)
	if v39 and (type(v40) == "number" and (v40 == v40 and math.abs(v40) ~= (1 / 0))) then
		return v40
	else
		return os.time()
	end
end
function v_u_1.isNonce(p41) -- name: isNonce
	local v42
	if type(p41) == "number" and (p41 == p41 and (p41 >= 1 and p41 <= 4294967295)) then
		v42 = p41 == math.floor(p41)
	else
		v42 = false
	end
	return v42
end
function v_u_1.nonce(p43) -- name: nonce
	return (p43 or Random.new()):NextInteger(1, 4294967295)
end
function v_u_1.isFresh(p44, p45) -- name: isFresh
	-- upvalues: (copy) v_u_1
	local v46
	if type(p44) == "number" and p44 == p44 then
		local v47 = v_u_1.now() - p44
		v46 = math.abs(v47) <= p45
	else
		v46 = false
	end
	return v46
end
local v_u_48 = {
	"Assets",
	"Cache",
	"Shared",
	"Packages",
	"Bundles",
	"Content",
	"Runtime",
	"Locale",
	"Storage",
	"Library"
}
function v_u_1.camoName(p49) -- name: camoName
	-- upvalues: (copy) v_u_48
	local v50 = p49 or Random.new()
	local v51 = table.create(8)
	for v52 = 1, 8 do
		local v53 = v50:NextInteger(1, 16)
		v51[v52] = string.sub("0123456789abcdef", v53, v53)
	end
	return v_u_48[v50:NextInteger(1, #v_u_48)] .. "_" .. table.concat(v51)
end
function v_u_1.channelName(p54, p55) -- name: channelName
	-- upvalues: (copy) v_u_1, (copy) v_u_48
	local v56 = p55 or Random.new()
	local v57 = p54 == "remote" and v_u_1.SALT.CHAN_REMOTE or v_u_1.SALT.CHAN_FOLDER
	local v58 = v_u_48[v56:NextInteger(1, #v_u_48)]
	local v59 = string.format("%04x", v56:NextInteger(0, 65535))
	return v58 .. "_" .. v59 .. string.format("%04x", v_u_1.mix(v_u_1.hash(v58 .. "_" .. v59), tonumber(v59, 16) or 0, v57) % 65536)
end
function v_u_1.isChannelName(p60, p61) -- name: isChannelName
	-- upvalues: (copy) v_u_48, (copy) v_u_1
	if type(p61) ~= "string" then
		return false
	end
	local v62, v63, v64 = string.match(p61, "^(%a+)_(%x%x%x%x)(%x%x%x%x)$")
	if not (v62 and table.find(v_u_48, v62)) then
		return false
	end
	local v65 = p60 == "remote" and v_u_1.SALT.CHAN_REMOTE or v_u_1.SALT.CHAN_FOLDER
	local v66 = tonumber(v64, 16)
	local v67 = string.lower(v63)
	return v66 == v_u_1.mix(v_u_1.hash(v62 .. "_" .. v67), tonumber(v67, 16) or 0, v65) % 65536
end
function v_u_1.findChannel(p68) -- name: findChannel
	-- upvalues: (copy) v_u_1
	if typeof(p68) ~= "Instance" then
		return nil, nil
	end
	local v69 = nil
	for _, v70 in ipairs(p68:GetChildren()) do
		if not (v70:IsA("Folder") and v_u_1.isChannelName("folder", v70.Name)) then
			continue
		end
		for _, v71 in ipairs(v70:GetChildren()) do
			if not (v71:IsA("RemoteEvent") and v_u_1.isChannelName("remote", v71.Name)) then
				continue
			end
			return v70, v71
		end
		v69 = v69 or v70
	end
	return v69, nil
end
function v_u_1.isValidDhPub(p72) -- name: isValidDhPub
	local v73
	if type(p72) == "number" and (p72 == p72 and (math.abs(p72) ~= (1 / 0) and p72 > 0)) then
		v73 = p72 < 9000000000000000
	else
		v73 = false
	end
	return v73
end
function v_u_1.dhKeypair() -- name: dhKeypair
	local v74 = Random.new()
	local v75 = v74:NextInteger(10000000, 89999999)
	local v76 = v74:NextInteger(10000000, 99999999)
	local v77 = v75 * 100000000 + v76
	return v77, v77
end
function v_u_1.dhShared(p78, p79) -- name: dhShared
	-- upvalues: (copy) v_u_1, (copy) v_u_35, (copy) v_u_30
	if not (v_u_1.isValidDhPub(p78) and v_u_1.isValidDhPub(p79)) then
		return nil
	end
	local v80 = math.min(p78, p79)
	local v81 = math.max(p78, p79)
	local v82 = v80 % 4294967296
	local v83 = v80 / 4294967296
	local v84 = math.floor(v83) % 4294967296
	local v85 = v81 % 4294967296
	local v86 = v81 / 4294967296
	local v87 = math.floor(v86) % 4294967296
	local v88 = v_u_30(v82, v_u_35[3])
	local v89 = v_u_30(v85, v_u_35[7])
	local v90 = v_u_30(v84, v_u_35[1])
	local v91 = v_u_30(v87, v_u_35[5])
	local v92 = v_u_1.mix(v88, v89, v_u_35[8])
	return v_u_1.mix(v90, v91, v_u_35[2]) % 2097152 * 4294967296 + v92
end
local function v_u_98(p93, p94, p95, p96, p97) -- name: qr
	-- upvalues: (copy) v_u_30, (copy) v_u_32
	p93[p94] = (p93[p94] + p93[p95]) % 4294967296
	p93[p97] = v_u_32(v_u_30(p93[p97], p93[p94]), 16)
	p93[p96] = (p93[p96] + p93[p97]) % 4294967296
	p93[p95] = v_u_32(v_u_30(p93[p95], p93[p96]), 12)
	p93[p94] = (p93[p94] + p93[p95]) % 4294967296
	p93[p97] = v_u_32(v_u_30(p93[p97], p93[p94]), 8)
	p93[p96] = (p93[p96] + p93[p97]) % 4294967296
	p93[p95] = v_u_32(v_u_30(p93[p95], p93[p96]), 7)
end
local function v_u_107(p99, p100, p101, p102, p103) -- name: chachaBlock
	-- upvalues: (copy) v_u_98
	local v104 = {
		2652589095,
		1391502297,
		1015898549,
		3833204499,
		p99[3],
		p99[7],
		p99[1],
		p99[5],
		p99[8],
		p99[2],
		p99[6],
		p99[4],
		p100,
		p101,
		p102,
		p103
	}
	local v105 = table.clone(v104)
	for _ = 1, 10 do
		v_u_98(v105, 1, 5, 9, 13)
		v_u_98(v105, 2, 6, 10, 14)
		v_u_98(v105, 3, 7, 11, 15)
		v_u_98(v105, 4, 8, 12, 16)
		v_u_98(v105, 1, 6, 11, 16)
		v_u_98(v105, 2, 7, 12, 13)
		v_u_98(v105, 3, 8, 9, 14)
		v_u_98(v105, 4, 5, 10, 15)
	end
	for v106 = 1, 16 do
		v105[v106] = (v105[v106] + v104[v106]) % 4294967296
	end
	return v105
end
v_u_1.chachaBlock = v_u_107
local function v_u_121(p108, p109, p110, p111) -- name: xorStream
	-- upvalues: (copy) v_u_107, (copy) v_u_30, (copy) v_u_29, (copy) v_u_34
	local v112 = #p111
	local v113 = buffer.fromstring(p111)
	local v114 = 0
	local v115 = 1
	while true do
		if v114 >= v112 then
			return buffer.tostring(v113)
		end
		local v116 = v_u_107(p108, v115, p109, p110, 10886971)
		for v117 = 1, 16 do
			if v114 + 4 > v112 then
				local v118 = v116[v117]
				while v114 < v112 do
					local v119 = v_u_30(buffer.readu8(v113, v114), (v_u_29(v118, 255)))
					buffer.writeu8(v113, v114, v119)
					v118 = v_u_34(v118, 8)
					v114 = v114 + 1
				end
				break
			end
			local v120 = v_u_30(buffer.readu32(v113, v114), v116[v117])
			buffer.writeu32(v113, v114, v120)
			v114 = v114 + 4
		end
		v115 = v115 + 1
	end
end
local function v_u_123(p122) -- name: sipRound
	-- upvalues: (copy) v_u_32, (copy) v_u_30
	p122[1] = (p122[1] + p122[2]) % 4294967296
	p122[2] = v_u_30(v_u_32(p122[2], 5), p122[1])
	p122[1] = v_u_32(p122[1], 16)
	p122[3] = (p122[3] + p122[4]) % 4294967296
	p122[4] = v_u_30(v_u_32(p122[4], 8), p122[3])
	p122[1] = (p122[1] + p122[4]) % 4294967296
	p122[4] = v_u_30(v_u_32(p122[4], 7), p122[1])
	p122[3] = (p122[3] + p122[2]) % 4294967296
	p122[2] = v_u_30(v_u_32(p122[2], 13), p122[3])
	p122[3] = v_u_32(p122[3], 16)
end
local function v_u_134(p124, p125, p126) -- name: mac
	-- upvalues: (copy) v_u_30, (copy) v_u_123, (copy) v_u_33, (copy) v_u_31
	local v127 = {
		p124,
		p125,
		v_u_30(1000235713, p124),
		(v_u_30(3557130152, p125))
	}
	local v128 = #p126
	local v129 = buffer.fromstring(p126)
	local v130 = 0
	while v130 + 4 <= v128 do
		local v131 = buffer.readu32(v129, v130)
		v127[4] = v_u_30(v127[4], v131)
		v_u_123(v127)
		v_u_123(v127)
		v127[1] = v_u_30(v127[1], v131)
		v130 = v130 + 4
	end
	local v132 = v_u_33(v128 % 256, 24)
	local v133 = 0
	while v130 < v128 do
		v132 = v_u_31(v132, (v_u_33(buffer.readu8(v129, v130), v133)))
		v133 = v133 + 8
		v130 = v130 + 1
	end
	v127[4] = v_u_30(v127[4], v132)
	v_u_123(v127)
	v_u_123(v127)
	v127[1] = v_u_30(v127[1], v132)
	v127[3] = v_u_30(v127[3], 165)
	v_u_123(v127)
	v_u_123(v127)
	v_u_123(v127)
	v_u_123(v127)
	return v_u_30(v127[2], v127[4])
end
function v_u_1.session(p135, p136, p137, p138, p139) -- name: session
	-- upvalues: (copy) v_u_30, (copy) v_u_107
	local v140 = type(p135) == "number" and p135 and p135 or 0
	local v141 = v140 % 4294967296
	local v142 = v140 / 4294967296
	local v143 = math.floor(v142) % 4294967296
	local v144 = type(p136) == "number" and p136 and p136 or 0
	local v145 = v144 % 4294967296
	local v146 = v144 / 4294967296
	local v147 = math.floor(v146) % 4294967296
	local v148 = type(p137) == "number" and p137 and p137 or 0
	local v149 = v148 % 4294967296
	local v150 = v148 / 4294967296
	local v151 = math.floor(v150) % 4294967296
	local v152 = type(p138) == "number" and p138 == p138 and (p138 % 4294967296 or 0) or 0
	local v153 = type(p139) == "number" and p139 == p139 and (p139 % 4294967296 or 0) or 0
	local v154 = {
		v151,
		v141,
		v147,
		v152,
		v143,
		v149,
		v145,
		v153
	}
	v154[4] = v_u_30(v154[4], (v_u_30(v141, 1849332165)))
	v154[8] = v_u_30(v154[8], (v_u_30(v143, 3000244079)))
	local v155 = v_u_107(v154, 0, 1585261201, v141, v152)
	local v156 = v_u_107(v154, 1, 2445534795, v143, v153)
	return {
		["enc"] = {
			v155[2],
			v155[5],
			v155[8],
			v155[11],
			v155[14],
			v155[3],
			v155[6],
			v155[9]
		},
		["mac"] = { v156[4], v156[7] },
		["chal"] = v156[10],
		["hsk"] = v156[13]
	}
end
function v_u_1.proof(p157, p158, p159) -- name: proof
	-- upvalues: (copy) v_u_1
	if type(p157) == "table" then
		return v_u_1.mix(v_u_1.mix(p158, p159, p157.hsk), p157.chal, v_u_1.SALT.PROOF)
	else
		return nil
	end
end
function v_u_1.seal(p160, p161, p162, p163) -- name: seal
	-- upvalues: (copy) v_u_121, (copy) v_u_1, (copy) v_u_134, (copy) v_u_30
	local v164 = v_u_121(p160.enc, p161, p162, p163)
	local v165 = string.pack("<I4d", p162, v_u_1.now())
	return v165 .. v164 .. string.pack("<I4", (v_u_134(v_u_30(p160.mac[1], p161), p160.mac[2], v165 .. v164)))
end
function v_u_1.open(p166, p167, p168) -- name: open
	-- upvalues: (copy) v_u_1, (copy) v_u_134, (copy) v_u_30, (copy) v_u_121
	if type(p166) ~= "table" or (type(p168) ~= "string" or #p168 < v_u_1.OVERHEAD) then
		return nil
	end
	local v169 = string.sub(p168, 1, 12)
	local v170 = string.sub(p168, 13, -5)
	if string.unpack("<I4", p168, #p168 - 3) ~= v_u_134(v_u_30(p166.mac[1], p167), p166.mac[2], v169 .. v170) then
		return nil
	end
	local v171, v172 = string.unpack("<I4d", v169)
	return v171, v_u_121(p166.enc, p167, v171, v170), v172
end
local function v_u_179(p173, p174) -- name: enc
	-- upvalues: (copy) v_u_179
	local v175 = type(p173)
	if v175 == "boolean" then
		p174[#p174 + 1] = p173 and "T" or "F"
		return
	elseif v175 == "number" then
		p174[#p174 + 1] = "N" .. string.pack("<d", p173)
		return
	elseif v175 == "string" then
		p174[#p174 + 1] = "S" .. string.pack("<s4", p173)
		return
	elseif v175 == "table" then
		local v176 = 0
		for _ in pairs(p173) do
			v176 = v176 + 1
		end
		p174[#p174 + 1] = "M" .. string.pack("<I4", v176)
		for v177, v178 in pairs(p173) do
			v_u_179(v177, p174)
			v_u_179(v178, p174)
		end
	else
		p174[#p174 + 1] = "Z"
	end
end
function v_u_1.encode(p180) -- name: encode
	-- upvalues: (copy) v_u_179
	local v181 = {}
	v_u_179(p180, v181)
	return table.concat(v181)
end
local function v_u_195(p182, p183, p184) -- name: dec
	-- upvalues: (copy) v_u_195
	local v185 = (p184 or 0) + 1
	if v185 > 32 or #p182 < p183 then
		return nil, #p182 + 1
	end
	local v186 = string.sub(p182, p183, p183)
	local v187 = p183 + 1
	if v186 == "T" then
		return true, v187
	end
	if v186 == "F" then
		return false, v187
	end
	if v186 == "N" then
		if v187 + 7 > #p182 then
			return nil, #p182 + 1
		else
			return string.unpack("<d", p182, v187)
		end
	end
	if v186 == "S" then
		if v187 + 3 > #p182 then
			return nil, #p182 + 1
		else
			local v188 = string.unpack("<I4", p182, v187)
			if v187 + 3 + v188 > #p182 then
				return nil, #p182 + 1
			else
				return string.unpack("<s4", p182, v187)
			end
		end
	end
	if v186 ~= "M" then
		return nil, v187
	end
	if v187 + 3 > #p182 then
		return nil, #p182 + 1
	end
	local v189, v190 = string.unpack("<I4", p182, v187)
	if v189 > 8192 then
		return nil, #p182 + 1
	end
	local v191 = {}
	for _ = 1, v189 do
		if #p182 < v190 then
			break
		end
		local v192, v193 = v_u_195(p182, v190, v185)
		local v194
		v194, v190 = v_u_195(p182, v193, v185)
		if v192 == nil or v192 ~= v192 then
			continue
		end
		v191[v192] = v194
	end
	return v191, v190
end
function v_u_1.decode(p196) -- name: decode
	-- upvalues: (copy) v_u_195
	if type(p196) ~= "string" or p196 == "" then
		return nil
	end
	local v197 = v_u_195
	local v198, v199 = pcall(v197, p196, 1, 0)
	return v198 and v199 and v199 or nil
end
v_u_1.MSG = table.freeze({
	["CHALLENGE"] = 1,
	["SCREEN"] = 2,
	["TRAP"] = 3,
	["TOAST"] = 4,
	["FREECAM"] = 5,
	["NOTICE"] = 6
})
v_u_1.CODES = table.freeze(v_u_1.CODES)
v_u_1.SALT = table.freeze(v_u_1.SALT)
v_u_1.HS = table.freeze(v_u_1.HS)
v_u_1.GLOBALS = table.freeze(v_u_1.GLOBALS)
v_u_1.NATIVES = table.freeze(v_u_1.NATIVES)
v_u_1.PROBES = table.freeze(v_u_1.PROBES)
return table.freeze(v_u_1)