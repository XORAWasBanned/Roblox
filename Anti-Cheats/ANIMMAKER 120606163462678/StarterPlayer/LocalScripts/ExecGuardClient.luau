-- Path: StarterPlayer.StarterPlayerScripts.ExecGuardClient
-- Client-side executor detection via string-interning allocation cost.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local localPlayer = Players.LocalPlayer
local reportRemote = ReplicatedStorage:WaitForChild("ExecGuardReport", 30)

-- Tunables
local GC_STEP          = 0.2   -- poll interval while waiting for a GC pass
local GC_TIMEOUT       = 20    -- give up waiting after this many seconds
local MIN_BASELINE_KB  = 3     -- discard samples whose control group is too small
local CLEAN_RATIO      = 0.34  -- namesKB / noiseKB above this => looks clean
local STRIKES_TO_KICK  = 3     -- consecutive suspicious samples before kicking
local LOG_HISTORY      = 8     -- samples kept for the server report

-- Executor API names, stored REVERSED on purpose.
-- Writing the plain names here would intern them from this very script and
-- make every legitimate client look guilty. Comments show the decoded name.
local REVERSED_NAMES = {
	"iuhteg",              -- gethui
	"ferenolc",            -- cloneref
	"dohtematemkooh",      -- hookmetamethod
	"rotucexeyfitnedi",    -- identifyexecutor
	"tessamotsucteg",      -- getcustomasset
	"snoitcennocteg",      -- getconnections
	"rellackcehc",         -- checkcaller
	"erusolccwen",         -- newcclosure
	"vnegteg",             -- getgenv
	"elifetirw",           -- writefile
	"dohtemllacemanteg",   -- getnamecallmethod
	"elbatatemwarteg",     -- getrawmetatable
	"noitcnufkooh",        -- hookfunction
	"draobpilctes",        -- setclipboard
	"elifdaer",            -- readfile
	"elifsi",              -- isfile
	"cgteg",               -- getgc
	"ytitnedidaerhttes",   -- setthreadidentity
	"vnerteg",             -- getrenv
	"vnesteg",             -- getsenv
	"langiserif",          -- firesignal
	"rotcetedkcilcerif",   -- fireclickdetector
	"erusolcrotucexesi",   -- isexecutorclosure
	"ytitnedidaerhtteg",   -- getthreadidentity
	"elipmoced",           -- decompile
	"ecnatsnievas",        -- saveinstance
	"lerevomesuom",        -- mousemoverel
	"tropelet_no_eueuq",   -- queue_on_teleport
	"sserpmoc4zl",         -- lz4compress
	"edocetybtpircsteg",   -- getscriptbytecode
	"pacspftes",           -- setfpscap
	"elifdneppa",          -- appendfile
	"seliftsil",           -- listfiles
	"redlofekam",          -- makefolder
	"elifled",             -- delfile
	"redlofled",           -- delfolder
	"redlofsi",            -- isfolder
	"elifdaol",            -- loadfile
	"elifod",              -- dofile
	"tpircsgnillacteg",    -- getcallingscript
	"erusolctpircsteg",    -- getscriptclosure
	"hsahtpircsteg",       -- getscripthash
	"stpircsteg",          -- getscripts
	"seludomdedaolteg",    -- getloadedmodules
	"stpircsgninnurteg",   -- getrunningscripts
	"secnatsniteg",        -- getinstances
	"secnatsnilinteg",     -- getnilinstances
	"tpmorpytimixorperif", -- fireproximityprompt
	"tseretnihcuoterif",   -- firetouchinterest
	"ytreporpneddihteg",   -- gethiddenproperty
	"ytreporpneddihtes",   -- sethiddenproperty
	"elbatpircstes",       -- setscriptable
	"elbatpircssi",        -- isscriptable
	"elbatatemwartes",     -- setrawmetatable
	"ylnodaertes",         -- setreadonly
	"ylnodaersi",          -- isreadonly
	"eulavputeg",          -- getupvalue
	"seulavputeg",         -- getupvalues
	"eulavputes",          -- setupvalue
	"tnatsnocteg",         -- getconstant
	"stnatsnocteg",        -- getconstants
	"tnatsnoctes",         -- setconstant
	"otorpteg",            -- getproto
	"sotorpteg",           -- getprotos
	"kcatsteg",            -- getstack
	"kcatstes",            -- setstack
	"etadilavni_ehcac",    -- cache_invalidate
	"dehcacsi_ehcac",      -- cache_iscached
	"ecalper_ehcac",       -- cache_replace
	"secnatsnierapmoc",    -- compareinstances
	"edocne46esab_tpyrc",  -- crypt_base64encode
	"edocne_46esab",       -- base64_encode
	"edoced_46esab",       -- base64_decode
	"sserpmoced4zl",       -- lz4decompress
	"xobegassem",          -- messagebox
	"tnirpelosnocr",       -- rconsoleprint
	"emanelosnocr",        -- rconsolename
	"raelcelosnoc",        -- rconsoleclear
	"pacspfteg",           -- getfpscap
	"evitcaxbrsi",         -- isrbxactive
	"evitcaemagsi",        -- isgameactive
	"kcilc1esuom",         -- mouse1click
	"sserp1esuom",         -- mouse1press
	"esaeler1esuom",       -- mouse1release
	"kcilc2esuom",         -- mouse2click
	"sserpyek",            -- keypress
	"esaeleryek",          -- keyrelease
	"evitcawodniwsi",      -- iswindowactive
	"langisetacilper",     -- replicatesignal
	"noitcnuferotser",     -- restorefunction
	"noitcnufenolc",       -- clonefunction
	"erusolccsi",          -- iscclosure
	"erusolclsi",          -- islclosure
	"erusolclwen",         -- newlclosure
	"emanrotucexeteg",     -- getexecutorname
	"draobpilcteg",        -- getclipboard
	"suidarnoitalumistes", -- setsimulationradius
}

-- Block until a garbage-collection pass has happened. The table's only entry is
-- weak, so it vanishes once GC runs. Bails out after GC_TIMEOUT seconds.
local function waitForGarbageCollection()
	local weakRef = setmetatable({}, { __mode = "v" })
	weakRef[1] = {}

	local start = os.clock()
	while weakRef[1] ~= nil and os.clock() - start < GC_TIMEOUT do
		task.wait(GC_STEP)
	end
end

-- Random lowercase string of the requested length (the control group).
local function randomLowerString(length)
	local chars = table.create(length)
	for i = 1, length do
		chars[i] = string.char(math.random(97, 122)) -- 'a'..'z'
	end
	return table.concat(chars)
end

-- Reverse every string in the list and return how many KB of NEW string memory
-- that cost. Results that are already interned are essentially free.
local function measureReverseCostKB(strings)
	local reversed = table.create(#strings)
	local before = collectgarbage("count")

	for i = 1, #strings do
		reversed[i] = string.reverse(strings[i])
	end

	return collectgarbage("count") - before
end

local recentSamples = {}
local suspiciousStreak = 0

while true do
	-- Two GC passes so both measurements start from a settled heap.
	waitForGarbageCollection()
	waitForGarbageCollection()

	-- Control group: same count and same lengths, but random contents.
	local noise = table.create(#REVERSED_NAMES)
	for i, name in ipairs(REVERSED_NAMES) do
		noise[i] = randomLowerString(#name)
	end

	local noiseKB = measureReverseCostKB(noise)          -- expected allocation
	local namesKB = measureReverseCostKB(REVERSED_NAMES) -- actual allocation

	-- Only trust the sample if the baseline is big enough and GC didn't
	-- shrink the heap mid-measurement (negative delta).
	if noiseKB >= MIN_BASELINE_KB and namesKB >= 0 then
		local ratio = namesKB / noiseKB

		table.insert(recentSamples, string.format(
			"t=%d %d/%dKB=%.2f", time(), namesKB, noiseKB, ratio
		))
		if #recentSamples > LOG_HISTORY then
			table.remove(recentSamples, 1)
		end

		if ratio > CLEAN_RATIO then
			suspiciousStreak = 0        -- names cost real memory => clean
		else
			suspiciousStreak += 1       -- names were already interned => suspect
		end

		if suspiciousStreak >= STRIKES_TO_KICK then
			if reportRemote then
				reportRemote:FireServer(table.concat(recentSamples, "; "))
			end
			task.wait(1) -- let the report go out before the kick
			localPlayer:Kick("Exploit detected (executor attached).")
			return
		end
	end

	task.wait(1)
end