-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Shared.u5
-- Shared cryptographic, protocol, and utility module for Sideeye

local Workspace = game:GetService("Workspace")

local Shared = {
	LEGACY_FOLDER = "Sideeye_ReplicatedStorage",
	HANDSHAKE = 65535,
	PROBE = 65534,
	READY = 65533,
	DONE = 255,

	CODES = {
		HB = 0,
		SVC = 1,
		ASSET = 2,
		EXEC = 3,
		TRAP = 4,
		FOCUS = 5,
		ENV = 6,
		CON = 7,
		HOOK = 8,
		THREAD = 9,
		SPY = 10,
		LOG = 11,
		CORE = 12,
		STR = 13,
		CTX = 14,
		DBG = 15,
		PRE = 16,
		SPIKE = 17,
		GUI = 18,
		POISON = 19,
		SELTRAP = 20,
		CASSET = 21,
		FPRINT = 22,
		MOVER = 23,
		HITBOX = 24,
		INTEG = 25,
		GUARD = 26,
		META = 27,
		AIMBOT = 28,
		VOTE = 29,
	},

	EXTRA_MAX = 480,

	SALT = {
		HB = 10911,
		DONE = 27957,
		SEAL = 31803,
		PROOF = 1064420057,
		CHAN_FOLDER = 20947,
		CHAN_REMOTE = 11927,
	},

	HS = {
		SKEW = 30,
		PACKET_SKEW = 45,
		INBOUND_SKEW = 120,
		SEQ_WINDOW = 4096,
		NONCE_TTL = 15,
		ZERO_GRACE = 10,
		MAX_STRIKES = 3,
	},

	OVERHEAD = 16,

	GLOBALS = {
		"pcall", "xpcall", "error", "assert",
		"rawget", "rawset", "rawequal",
		"tostring", "tonumber", "type", "typeof", "select",
		"setmetatable", "getmetatable",
		"next", "pairs", "ipairs",
		"require", "getfenv", "setfenv", "newproxy",
		"gcinfo", "collectgarbage",
		"unpack", "print", "warn",
	},

	NATIVES = {
		"game.GetService", "game.FindService", "game.FindFirstChild", "game.IsA",
		"Instance.new", "RemoteEvent.FireServer", "RemoteFunction.InvokeServer",
		"task.spawn", "task.defer", "task.wait", "task.delay",
		"coroutine.wrap", "coroutine.create",
		"game.Destroy", "game.GetChildren", "game.GetDescendants",
		"game.FindFirstChildOfClass", "game.WaitForChild", "game.GetPropertyChangedSignal",
		"debug.traceback", "LogService.GetLogHistory", "Players.GetPlayers",
		"Stats.GetTotalMemoryUsageMb", "StarterGui.GetCore", "StarterGui.SetCore",
	},

	PROBES = { "__index", "__namecall", "__newindex" },

	MSG = table.freeze({
		CHALLENGE = 1,
		SCREEN = 2,
		TRAP = 3,
		TOAST = 4,
		FREECAM = 5,
		NOTICE = 6,
	}),
}

-- Watchdog heartbeats for background scanner threads (slots 1..16)
local threadTimestamps = {}
local initTime = os.clock()
for i = 1, 16 do
	threadTimestamps[i] = initTime
end

local claimedSlots = {}

function Shared.claim(slotIndex: number)
	if type(slotIndex) ~= "number"
		or slotIndex ~= slotIndex
		or slotIndex < 1
		or slotIndex > 16
		or slotIndex % 1 ~= 0
		or claimedSlots[slotIndex]
	then
		return nil
	end

	claimedSlots[slotIndex] = true
	return function()
		threadTimestamps[slotIndex] = os.clock()
	end
end

function Shared.staleMask(maxAge: number?): number
	local timeout = (type(maxAge) ~= "number" or maxAge ~= maxAge or maxAge <= 0) and 120 or maxAge
	timeout = math.max(timeout, 90)

	local now = os.clock()
	local mask = 0
	for slot = 1, 8 do
		local lastBeat = threadTimestamps[slot]
		if not lastBeat or (now - lastBeat) > timeout then
			mask = bit32.bor(mask, bit32.lshift(1, slot))
		end
	end
	return mask
end

function Shared.mix(a: number, b: number, seed: number): number
	local x = (type(a) == "number" and a == a and math.abs(a) ~= math.huge) and math.floor(a) or 0
	local y = (type(b) == "number" and b == b and math.abs(b) ~= math.huge) and math.floor(b) or 0
	local s = ((type(seed) == "number" and seed == seed and math.abs(seed) ~= math.huge) and math.floor(seed) or 0) % 4294967296

	local state = bit32.bxor(s, 3332679571)
	for _, val in ipairs({ x, y }) do
		local word = val % 4294967296
		local mixed = (bit32.bxor(state, word) * 194229) % 4294967296
		state = bit32.lrotate(mixed, 17)
	end

	return bit32.bxor(state, bit32.rshift(state, 15))
end

function Shared.hash(str: string): number
	local h = 758484428
	for i = 1, #str do
		local b = string.byte(str, i)
		h = bit32.lrotate((bit32.bxor(h, b) * 127957) % 4294967296, 11)
	end
	return h
end

local bitBand = bit32.band
local bitBxor = bit32.bxor
local bitBor = bit32.bor
local bitLrotate = bit32.lrotate
local bitLshift = bit32.lshift
local bitRshift = bit32.rshift

local DH_CONSTANTS = {
	2050789861,
	527107282,
	3361614487,
	886567264,
	2601413690,
	1386338548,
	3863575324,
	230925702,
}

function Shared.now(): number
	local ok, serverTime = pcall(Workspace.GetServerTimeNow, Workspace)
	if ok and type(serverTime) == "number" and serverTime == serverTime and math.abs(serverTime) ~= math.huge then
		return serverTime
	end
	return os.time()
end

function Shared.isNonce(n: any): boolean
	return type(n) == "number"
		and n == n
		and n >= 1
		and n <= 4294967295
		and n == math.floor(n)
end

function Shared.nonce(rng: Random?): number
	return (rng or Random.new()):NextInteger(1, 4294967295)
end

function Shared.isFresh(timestamp: any, maxSkew: number): boolean
	if type(timestamp) == "number" and timestamp == timestamp then
		return math.abs(Shared.now() - timestamp) <= maxSkew
	end
	return false
end

local CAMO_PREFIXES = {
	"Assets",
	"Cache",
	"Shared",
	"Packages",
	"Bundles",
	"Content",
	"Runtime",
	"Locale",
	"Storage",
	"Library",
}

function Shared.camoName(rng: Random?): string
	local r = rng or Random.new()
	local hexChars = table.create(8)
	for i = 1, 8 do
		local idx = r:NextInteger(1, 16)
		hexChars[i] = string.sub("0123456789abcdef", idx, idx)
	end
	return CAMO_PREFIXES[r:NextInteger(1, #CAMO_PREFIXES)] .. "_" .. table.concat(hexChars)
end

function Shared.channelName(kind: string, rng: Random?): string
	local r = rng or Random.new()
	local salt = (kind == "remote") and Shared.SALT.CHAN_REMOTE or Shared.SALT.CHAN_FOLDER
	local prefix = CAMO_PREFIXES[r:NextInteger(1, #CAMO_PREFIXES)]
	local randHex = string.format("%04x", r:NextInteger(0, 65535))
	local base = prefix .. "_" .. randHex
	local tag = Shared.mix(Shared.hash(base), tonumber(randHex, 16) or 0, salt) % 65536
	return base .. string.format("%04x", tag)
end

function Shared.isChannelName(kind: string, name: any): boolean
	if type(name) ~= "string" then
		return false
	end

	local prefix, randHex, tagHex = string.match(name, "^(%a+)_(%x%x%x%x)(%x%x%x%x)$")
	if not (prefix and table.find(CAMO_PREFIXES, prefix)) then
		return false
	end

	local salt = (kind == "remote") and Shared.SALT.CHAN_REMOTE or Shared.SALT.CHAN_FOLDER
	local expectedTag = tonumber(tagHex, 16)
	local lowerHex = string.lower(randHex)
	local computedTag = Shared.mix(Shared.hash(prefix .. "_" .. lowerHex), tonumber(lowerHex, 16) or 0, salt) % 65536
	return expectedTag == computedTag
end

function Shared.findChannel(parent: Instance): (Folder?, RemoteEvent?)
	if typeof(parent) ~= "Instance" then
		return nil, nil
	end

	local fallbackFolder = nil
	for _, child in ipairs(parent:GetChildren()) do
		if child:IsA("Folder") and Shared.isChannelName("folder", child.Name) then
			for _, subChild in ipairs(child:GetChildren()) do
				if subChild:IsA("RemoteEvent") and Shared.isChannelName("remote", subChild.Name) then
					return child, subChild
				end
			end
			fallbackFolder = fallbackFolder or child
		end
	end

	return fallbackFolder, nil
end

-- Modular exponentiation (base^exp mod modVal) avoiding 53-bit float overflow
local function powMod(base: number, exp: number, modVal: number): number
	local b = base % modVal
	local e = math.floor(exp)
	local result = 1

	while e > 0 do
		if e % 2 == 1 then
			local rMod = result % modVal
			local bHigh = math.floor(b / 65536)
			local bLow = b % 65536
			result = ((rMod * bHigh) % modVal * 65536 % modVal + rMod * bLow) % modVal
		end

		local bMod = b % modVal
		local bHigh = math.floor(b / 65536)
		local bLow = b % 65536
		b = ((bMod * bHigh) % modVal * 65536 % modVal + bMod * bLow) % modVal
		e = math.floor(e / 2)
	end

	return result
end

function Shared.isValidDhPub(pub: any): boolean
	return type(pub) == "number"
		and pub == pub
		and math.abs(pub) ~= math.huge
		and pub > 0
		and pub < 9000000000000000
end

function Shared.dhKeypair(): (number, number)
	local rng = Random.new()
	local priv1 = rng:NextInteger(131072, 2147483577)
	local priv2 = rng:NextInteger(4096, 2095131)

	local pub1 = powMod(5, priv1, 2147483579)
	local pub2 = powMod(5, priv2, 2095133)

	local combinedPriv = priv2 * 4294967296 + priv1
	local combinedPub = pub2 * 4294967296 + pub1
	return combinedPriv, combinedPub
end

function Shared.dhShared(privKey: number, peerPubKey: number): number?
	if not (Shared.isValidDhPub(privKey) and Shared.isValidDhPub(peerPubKey)) then
		return nil
	end

	local priv1 = math.floor(privKey % 4294967296)
	local priv2 = math.floor(privKey / 4294967296)
	local pub1 = math.floor(peerPubKey % 4294967296)
	local pub2 = math.floor(peerPubKey / 4294967296)

	if priv1 <= 1 or priv1 >= 2147483578 or priv2 <= 1 or priv2 >= 2095132 then
		return nil
	end
	if pub1 <= 1 or pub1 >= 2147483578 or pub2 <= 1 or pub2 >= 2095132 then
		return nil
	end

	local s1 = powMod(pub1, priv1, 2147483579)
	local s2 = powMod(pub2, priv2, 2095133)

	local k1 = bitBxor(s1, DH_CONSTANTS[3])
	local k2 = bitBxor(s2, DH_CONSTANTS[7])
	local m1 = bitBxor(Shared.mix(s1, s2, DH_CONSTANTS[4]), DH_CONSTANTS[1])
	local m2 = bitBxor(Shared.mix(s2, s1, DH_CONSTANTS[6]), DH_CONSTANTS[5])

	local low = Shared.mix(k1, k2, DH_CONSTANTS[8])
	local high = Shared.mix(m1, m2, DH_CONSTANTS[2]) % 2097152
	return high * 4294967296 + low
end

-- ChaCha20 quarter-round
local function quarterRound(state: { number }, a: number, b: number, c: number, d: number)
	state[a] = (state[a] + state[b]) % 4294967296
	state[d] = bitLrotate(bitBxor(state[d], state[a]), 16)
	state[c] = (state[c] + state[d]) % 4294967296
	state[b] = bitLrotate(bitBxor(state[b], state[c]), 12)
	state[a] = (state[a] + state[b]) % 4294967296
	state[d] = bitLrotate(bitBxor(state[d], state[a]), 8)
	state[c] = (state[c] + state[d]) % 4294967296
	state[b] = bitLrotate(bitBxor(state[b], state[c]), 7)
end

local function chachaBlock(key: { number }, counter: number, nonce1: number, nonce2: number, nonce3: number): { number }
	local initial = {
		2652589095, 1391502297, 1015898549, 3833204499,
		key[3], key[7], key[1], key[5],
		key[8], key[2], key[6], key[4],
		counter, nonce1, nonce2, nonce3,
	}

	local working = table.clone(initial)
	for _ = 1, 10 do
		quarterRound(working, 1, 5, 9, 13)
		quarterRound(working, 2, 6, 10, 14)
		quarterRound(working, 3, 7, 11, 15)
		quarterRound(working, 4, 8, 12, 16)
		quarterRound(working, 1, 6, 11, 16)
		quarterRound(working, 2, 7, 12, 13)
		quarterRound(working, 3, 8, 9, 14)
		quarterRound(working, 4, 5, 10, 15)
	end

	for i = 1, 16 do
		working[i] = (working[i] + initial[i]) % 4294967296
	end
	return working
end

Shared.chachaBlock = chachaBlock

local function xorStream(key: { number }, nonce1: number, nonce2: number, data: string): string
	local len = #data
	local buf = buffer.fromstring(data)
	local offset = 0
	local blockCounter = 1

	while offset < len do
		local keystream = chachaBlock(key, blockCounter, nonce1, nonce2, 10886971)
		for wordIdx = 1, 16 do
			if offset + 4 > len then
				local word = keystream[wordIdx]
				while offset < len do
					local xored = bitBxor(buffer.readu8(buf, offset), bitBand(word, 255))
					buffer.writeu8(buf, offset, xored)
					word = bitRshift(word, 8)
					offset += 1
				end
				break
			end

			local xoredWord = bitBxor(buffer.readu32(buf, offset), keystream[wordIdx])
			buffer.writeu32(buf, offset, xoredWord)
			offset += 4
		end
		blockCounter += 1
	end

	return buffer.tostring(buf)
end

-- SipHash-like 32-bit MAC
local function sipRound(v: { number })
	v[1] = (v[1] + v[2]) % 4294967296
	v[2] = bitBxor(bitLrotate(v[2], 5), v[1])
	v[1] = bitLrotate(v[1], 16)
	v[3] = (v[3] + v[4]) % 4294967296
	v[4] = bitBxor(bitLrotate(v[4], 8), v[3])
	v[1] = (v[1] + v[4]) % 4294967296
	v[4] = bitBxor(bitLrotate(v[4], 7), v[1])
	v[3] = (v[3] + v[2]) % 4294967296
	v[2] = bitBxor(bitLrotate(v[2], 13), v[3])
	v[3] = bitLrotate(v[3], 16)
end

local function computeMac(k0: number, k1: number, message: string): number
	local v = {
		k0,
		k1,
		bitBxor(1000235713, k0),
		bitBxor(3557130152, k1),
	}

	local len = #message
	local buf = buffer.fromstring(message)
	local offset = 0

	while offset + 4 <= len do
		local word = buffer.readu32(buf, offset)
		v[4] = bitBxor(v[4], word)
		sipRound(v)
		sipRound(v)
		v[1] = bitBxor(v[1], word)
		offset += 4
	end

	local tail = bitLshift(len % 256, 24)
	local shift = 0
	while offset < len do
		tail = bitBor(tail, bitLshift(buffer.readu8(buf, offset), shift))
		shift += 8
		offset += 1
	end

	v[4] = bitBxor(v[4], tail)
	sipRound(v)
	sipRound(v)
	v[1] = bitBxor(v[1], tail)

	v[3] = bitBxor(v[3], 165)
	sipRound(v)
	sipRound(v)
	sipRound(v)
	sipRound(v)

	return bitBxor(v[2], v[4])
end

function Shared.session(sharedSecret: number, localPub: number, remotePub: number, clientNonce: number, serverNonce: number)
	local s = (type(sharedSecret) == "number") and sharedSecret or 0
	local sLow = s % 4294967296
	local sHigh = math.floor(s / 4294967296) % 4294967296

	local lp = (type(localPub) == "number") and localPub or 0
	local lpLow = lp % 4294967296
	local lpHigh = math.floor(lp / 4294967296) % 4294967296

	local rp = (type(remotePub) == "number") and remotePub or 0
	local rpLow = rp % 4294967296
	local rpHigh = math.floor(rp / 4294967296) % 4294967296

	local cNonce = (type(clientNonce) == "number" and clientNonce == clientNonce) and (clientNonce % 4294967296) or 0
	local sNonce = (type(serverNonce) == "number" and serverNonce == serverNonce) and (serverNonce % 4294967296) or 0

	local seedKey = {
		rpHigh, sLow, lpHigh, cNonce,
		sHigh, rpLow, lpLow, sNonce,
	}
	seedKey[4] = bitBxor(seedKey[4], bitBxor(sLow, 1849332165))
	seedKey[8] = bitBxor(seedKey[8], bitBxor(sHigh, 3000244079))

	local block0 = chachaBlock(seedKey, 0, 1585261201, sLow, cNonce)
	local block1 = chachaBlock(seedKey, 1, 2445534795, sHigh, sNonce)

	return {
		enc = {
			block0[2], block0[5], block0[8], block0[11],
			block0[14], block0[3], block0[6], block0[9],
		},
		mac = { block1[4], block1[7] },
		chal = block1[10],
		hsk = block1[13],
	}
end

function Shared.proof(sessionState: any, clientNonce: number, serverNonce: number): number?
	if type(sessionState) == "table" then
		return Shared.mix(Shared.mix(clientNonce, serverNonce, sessionState.hsk), sessionState.chal, Shared.SALT.PROOF)
	end
	return nil
end

function Shared.seal(sessionState: any, direction: number, seq: number, payload: string): string
	local ciphertext = xorStream(sessionState.enc, direction, seq, payload)
	local header = string.pack("<I4d", seq, Shared.now())
	local body = header .. ciphertext
	local tag = computeMac(bitBxor(sessionState.mac[1], direction), sessionState.mac[2], body)
	return body .. string.pack("<I4", tag)
end

function Shared.open(sessionState: any, direction: number, packet: any): (number?, string?, number?)
	if type(sessionState) ~= "table" or type(packet) ~= "string" or #packet < Shared.OVERHEAD then
		return nil
	end

	local header = string.sub(packet, 1, 12)
	local ciphertext = string.sub(packet, 13, -5)
	local receivedTag = string.unpack("<I4", packet, #packet - 3)
	local expectedTag = computeMac(bitBxor(sessionState.mac[1], direction), sessionState.mac[2], header .. ciphertext)

	if receivedTag ~= expectedTag then
		return nil
	end

	local seq, timestamp = string.unpack("<I4d", header)
	local plaintext = xorStream(sessionState.enc, direction, seq, ciphertext)
	return seq, plaintext, timestamp
end

-- Binary serializer for Lua primitives and tables
local function encodeValue(val: any, out: { string })
	local valType = type(val)
	if valType == "boolean" then
		out[#out + 1] = val and "T" or "F"
	elseif valType == "number" then
		out[#out + 1] = "N" .. string.pack("<d", val)
	elseif valType == "string" then
		out[#out + 1] = "S" .. string.pack("<s4", val)
	elseif valType == "table" then
		local count = 0
		for _ in pairs(val) do
			count += 1
		end
		out[#out + 1] = "M" .. string.pack("<I4", count)
		for k, v in pairs(val) do
			encodeValue(k, out)
			encodeValue(v, out)
		end
	else
		out[#out + 1] = "Z"
	end
end

function Shared.encode(val: any): string
	local out = {}
	encodeValue(val, out)
	return table.concat(out)
end

local function decodeValue(buf: string, pos: number, depth: number?): (any, number)
	local currentDepth = (depth or 0) + 1
	if currentDepth > 32 or #buf < pos then
		return nil, #buf + 1
	end

	local tag = string.sub(buf, pos, pos)
	local nextPos = pos + 1

	if tag == "T" then
		return true, nextPos
	elseif tag == "F" then
		return false, nextPos
	elseif tag == "N" then
		if nextPos + 7 > #buf then
			return nil, #buf + 1
		end
		return string.unpack("<d", buf, nextPos)
	elseif tag == "S" then
		if nextPos + 3 > #buf then
			return nil, #buf + 1
		end
		local strLen = string.unpack("<I4", buf, nextPos)
		if nextPos + 3 + strLen > #buf then
			return nil, #buf + 1
		end
		return string.unpack("<s4", buf, nextPos)
	elseif tag == "M" then
		if nextPos + 3 > #buf then
			return nil, #buf + 1
		end
		local entryCount, cursor = string.unpack("<I4", buf, nextPos)
		if entryCount > 8192 then
			return nil, #buf + 1
		end

		local tbl = {}
		for _ = 1, entryCount do
			if #buf < cursor then
				break
			end
			local k, afterKey = decodeValue(buf, cursor, currentDepth)
			local v
			v, cursor = decodeValue(buf, afterKey, currentDepth)
			if k ~= nil and k == k then
				tbl[k] = v
			end
		end
		return tbl, cursor
	end

	return nil, nextPos
end

function Shared.decode(buf: any): any
	if type(buf) ~= "string" or buf == "" then
		return nil
	end
	local ok, result = pcall(decodeValue, buf, 1, 0)
	return (ok and result) or nil
end

Shared.CODES = table.freeze(Shared.CODES)
Shared.SALT = table.freeze(Shared.SALT)
Shared.HS = table.freeze(Shared.HS)
Shared.GLOBALS = table.freeze(Shared.GLOBALS)
Shared.NATIVES = table.freeze(Shared.NATIVES)
Shared.PROBES = table.freeze(Shared.PROBES)

return table.freeze(Shared)
