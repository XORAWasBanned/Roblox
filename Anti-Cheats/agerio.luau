local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = v1.LocalPlayer
local v4 = v2:WaitForChild("Gameplay")
local v5 = require(v4:WaitForChild("SharedGameplay"))
local v6 = v4:WaitForChild("Network")
local v7 = v5.NetworkNames
local v_u_8 = v6:WaitForChild(v7.AntiCheatReport)
local v9 = v6:WaitForChild(v7.AntiCheatChallenge)
local v_u_10 = v6:WaitForChild(v7.AntiCheatResponse)
local v_u_11 = {}
local v_u_12 = {
	"darkdex",
	"dex explorer",
	"infinite yield",
	"remotespy",
	"remote spy",
	"hydroxide",
	"script hub",
	"synapse",
	"krnl",
	"fluxus",
	"executor",
	"cmdbar",
	"iy_admin"
}
local v_u_13 = {
	"getgenv",
	"identifyexecutor",
	"syn",
	"KRNL_LOADED",
	"fluxus",
	"hookfunction",
	"hookmetamethod",
	"getrawmetatable",
	"setreadonly",
	"newcclosure",
	"getconnections",
	"firetouchinterest",
	"getnilinstances",
	"getgc",
	"islclosure",
	"iscclosure",
	"queue_on_teleport",
	"readfile",
	"writefile",
	"isfile"
}
local function v_u_17(p14) -- name: simpleHash
	local v15 = 5381
	for v16 = 1, #p14 do
		v15 = (v15 * 33 + string.byte(p14, v16)) % 2147483647
	end
	return v15
end
local function v_u_23(p18, p19) -- name: makeChallengeAnswer
	-- upvalues: (copy) v_u_17, (copy) v_u_3
	local v20 = v_u_17
	local v21 = tostring(p18)
	local v22 = v_u_3.UserId
	return v20(p19 .. ":" .. v21 .. ":" .. tostring(v22) .. ":AgaricIntegrity26")
end
local function v_u_25(p_u_24) -- name: fireReport
	-- upvalues: (copy) v_u_8
	pcall(function()
		-- upvalues: (ref) v_u_8, (copy) p_u_24
		v_u_8:FireServer(p_u_24)
	end)
end
local function v_u_26() -- name: reportSurface
	-- upvalues: (copy) v_u_25
	v_u_25({
		["Kind"] = "Surface",
		["Surface"] = "ClientIntegrity",
		["Version"] = 1
	})
end
local function v_u_32(p27, p28) -- name: reportSignal
	-- upvalues: (copy) v_u_11, (copy) v_u_25
	local v29 = p27 .. ":" .. p28
	local v30 = os.clock()
	local v31 = v_u_11[v29]
	if not v31 or v30 - v31 >= 120 then
		v_u_11[v29] = v30
		v_u_25({
			["Kind"] = "Signal",
			["Code"] = nil,
			["Detail"] = nil,
			["Code"] = p27,
			["Detail"] = p28
		})
	end
end
local function v_u_45(p_u_33) -- name: readGlobal
	local v43, v44 = pcall(function()
		-- upvalues: (copy) p_u_33
		local v34 = getfenv()
		local v35 = p_u_33
		local v36 = rawget(v34, v35)
		if v36 ~= nil then
			return v36
		end
		local v37 = _G
		local v38 = p_u_33
		local v39 = rawget(v37, v38)
		if v39 ~= nil then
			return v39
		end
		local v40 = shared
		if type(v40) ~= "table" then
			return nil
		end
		local v41 = shared
		local v42 = p_u_33
		return rawget(v41, v42)
	end)
	if v43 then
		return v44
	else
		return nil
	end
end
local function v_u_48() -- name: scanExecutorGlobals
	-- upvalues: (copy) v_u_13, (copy) v_u_45, (copy) v_u_32
	for _, v46 in ipairs(v_u_13) do
		local v47 = v_u_45(v46)
		if v47 ~= nil then
			v_u_32("ExecutorGlobal", v46 .. "=" .. typeof(v47))
			return
		end
	end
end
local function v_u_52(p49) -- name: checkName
	-- upvalues: (copy) v_u_12, (copy) v_u_32
	local v50 = string.lower(p49.Name)
	for _, v51 in ipairs(v_u_12) do
		if string.find(v50, v51, 1, true) then
			v_u_32("SuspiciousGui", p49:GetFullName())
			return true
		end
	end
	return false
end
local function v_u_58(p53) -- name: scanTree
	-- upvalues: (copy) v_u_52
	if p53 then
		local v54 = { p53 }
		local v55 = 0
		while #v54 > 0 and v55 < 120 do
			local v56 = v54[#v54]
			v54[#v54] = nil
			v55 = v55 + 1
			if v_u_52(v56) then
				return
			end
			for _, v57 in ipairs(v56:GetChildren()) do
				v54[#v54 + 1] = v57
			end
			if v55 % 25 == 0 then
				task.wait()
			end
		end
	end
end
local function v_u_62() -- name: checkProtectedScripts
	-- upvalues: (copy) v_u_3, (copy) v_u_32
	local v59 = v_u_3:FindFirstChild("PlayerScripts")
	if v59 then
		local v60 = v59:FindFirstChild("Gameplay")
		local v61 = v59:FindFirstChild("Framework")
		if v60 then
			v60 = v60:FindFirstChild("ClientGameplay")
		end
		if v61 then
			v61 = v61:FindFirstChild("ClientIntegrityProbe")
		end
		if v60 then
			if v60:IsA("LocalScript") and v60.Disabled then
				v_u_32("ProtectedScriptDisabled", "ClientGameplay")
			end
		else
			v_u_32("ProtectedScriptMissing", "ClientGameplay")
		end
		if v61 then
			if v61:IsA("LocalScript") and v61.Disabled then
				v_u_32("ProtectedScriptDisabled", "ClientIntegrityProbe")
			end
		else
			v_u_32("ProtectedScriptMissing", "ClientIntegrityProbe")
		end
	else
		v_u_32("ProtectedScriptMissing", "PlayerScripts")
		return
	end
end
local function v_u_63() -- name: runScan
	-- upvalues: (copy) v_u_26, (copy) v_u_48, (copy) v_u_62, (copy) v_u_58, (copy) v_u_3
	v_u_26()
	v_u_48()
	v_u_62()
	v_u_58(v_u_3:FindFirstChild("PlayerGui"))
	v_u_58(v_u_3:FindFirstChild("PlayerScripts"))
end
v9.OnClientEvent:Connect(function(p64)
	-- upvalues: (copy) v_u_32, (copy) v_u_23, (copy) v_u_10
	if type(p64) == "table" then
		local v65 = p64.Id
		local v_u_66 = tonumber(v65)
		local v67 = p64.Seed or ""
		local v68 = tostring(v67)
		if v_u_66 and v68 ~= "" then
			local v_u_69 = v_u_23(v_u_66, v68)
			pcall(function()
				-- upvalues: (ref) v_u_10, (copy) v_u_66, (copy) v_u_69
				v_u_10:FireServer(v_u_66, v_u_69, {
					["Surface"] = "ClientIntegrity"
				})
			end)
		else
			v_u_32("UnexpectedClientState", "bad challenge body")
		end
	else
		v_u_32("UnexpectedClientState", "bad challenge payload")
		return
	end
end)
v_u_25({
	["Kind"] = "Hello",
	["Surface"] = "ClientIntegrity",
	["Version"] = 1
})
v_u_26()
task.spawn(function()
	-- upvalues: (copy) v_u_63, (copy) v_u_32
	task.wait(2 + math.random())
	while true do
		local v70, v71 = pcall(v_u_63)
		if not v70 then
			v_u_32("IntegrityError", (tostring(v71)))
		end
		task.wait(35 + math.random() * 20)
	end
end)