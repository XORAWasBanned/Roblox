-- Path: Players.TheRealX_ORA.PlayerScripts.ExecGuard2Client
local v1 = {
	"elifsi",
	"ytitnedidaerhttes",
	"erusolcrotucexesi",
	"ytitnedidaerhtteg",
	"sserpmoc4zl",
	"edocetybtpircsteg",
	"elifdneppa",
	"seliftsil",
	"redlofekam",
	"elifled",
	"redlofled",
	"redlofsi",
	"elifdaol",
	"elifod",
	"tpircsgnillacteg",
	"erusolctpircsteg",
	"hsahtpircsteg",
	"stpircsteg",
	"seludomdedaolteg",
	"stpircsgninnurteg",
	"secnatsniteg",
	"secnatsnilinteg",
	"tpmorpytimixorperif",
	"ytreporpneddihteg",
	"ytreporpneddihtes",
	"elbatpircstes",
	"elbatpircssi",
	"elbatatemwartes",
	"eulavputeg",
	"seulavputeg",
	"eulavputes",
	"tnatsnocteg",
	"stnatsnocteg",
	"tnatsnoctes",
	"otorpteg",
	"sotorpteg",
	"kcatsteg",
	"kcatstes",
	"etadilavni_ehcac",
	"dehcacsi_ehcac",
	"ecalper_ehcac",
	"secnatsnierapmoc",
	"edocne46esab_tpyrc",
	"edocne_46esab",
	"edoced_46esab",
	"sserpmoced4zl",
	"xobegassem",
	"tnirpelosnocr",
	"emanelosnocr",
	"raelcelosnoc",
	"pacspfteg",
	"evitcaxbrsi",
	"evitcaemagsi",
	"kcilc1esuom",
	"sserp1esuom",
	"esaeler1esuom",
	"kcilc2esuom",
	"sserpyek",
	"esaeleryek",
	"evitcawodniwsi",
	"langisetacilper",
	"noitcnuferotser",
	"noitcnufenolc",
	"erusolccsi",
	"erusolclsi",
	"erusolclwen",
	"draobpilcteg",
	"suidarnoitalumistes"
}
local v2 = {
	"ehcacwardraelc",
	"ytreporprednerteg",
	"ytreporprednertes",
	"jborednersi",
	"eulavkcabllacteg",
	"noitcnuftpircsteg",
	"erusolckcehc",
	"tpyrcne_tpyrc",
	"tpyrced_tpyrc",
	"hsah_tpyrc",
	"yeketareneg_tpyrc",
	"setybetareneg_tpyrc",
	"tseuqer_ptth",
	"cgretlif",
	"gerteg",
	"vnemteg"
}
local v_u_3 = game:GetService("Players")
local v_u_4 = game:GetService("ReplicatedStorage")
local v_u_5 = v_u_4:WaitForChild("ExecGuardTrace", 30)
local v_u_6 = os.clock()
if v_u_5 then
	v_u_5:FireServer(string.format("t=%.1f step %s", os.clock() - v_u_6, "script started"))
end
local v7 = table.clone(v1)
for _, v8 in v2 do
	table.insert(v7, v8)
end
local v_u_9 = {
	["ExecStrings"] = {
		["Start"] = 1,
		["Every"] = 1,
		["Settle"] = 20,
		["Low"] = 0.6,
		["Need"] = 3,
		["Spread"] = 0.25,
		["Agree"] = 0.05,
		["MinBytes"] = 1000,
		["Tries"] = 6,
		["Reversed"] = nil,
		["Reversed"] = v7
	}
}
local v10, v_u_11 = pcall(function()
	-- upvalues: (copy) v_u_4
	return require(v_u_4:WaitForChild("AcTest"):WaitForChild("ExecStrings"))
end)
local v12 = v10 and "module loaded" or ("module FAILED %*"):format(v_u_11)
if v_u_5 then
	v_u_5:FireServer(string.format("t=%.1f step %s", os.clock() - v_u_6, v12))
end
local v14, v15 = pcall(function()
	-- upvalues: (copy) v_u_11, (copy) v_u_9
	return v_u_11.new({
		["shared"] = v_u_9,
		["spawn"] = task.spawn,
		["wait"] = task.wait,
		["clock"] = os.clock,
		["kb"] = function() -- name: kb
			local v13 = collectgarbage("count")
			return math.floor(v13)
		end
	})
end)
local v16 = v14 and "check made" or ("check FAILED %*"):format(v15)
if v_u_5 then
	v_u_5:FireServer(string.format("t=%.1f step %s", os.clock() - v_u_6, v16))
end
local v_u_17 = v_u_4:WaitForChild("ExecGuardReport", 30)
local v18 = v_u_17 and "loop running" or "no report remote"
local v19, v_u_20, v_u_21, v_u_22
if v_u_5 then
	v_u_5:FireServer(string.format("t=%.1f step %s", os.clock() - v_u_6, v18))
	v19 = 0
	v_u_20 = 0
	v_u_21 = 0
	v_u_22 = ""
else
	v19 = 0
	v_u_20 = 0
	v_u_21 = 0
	v_u_22 = ""
end
task.wait(1)
local v23 = v15.Check
local v24, v_u_25, v_u_26 = pcall(v23)
if not v24 then
	v_u_21 = v_u_21 + 1
	local v27 = tostring(v_u_25)
	v_u_22 = string.sub(v27, 1, 120)
	v_u_26 = nil
	v_u_25 = nil
end
if v_u_5 and (v_u_25 or v19 <= os.clock() - v_u_6) then
	v19 = v19 + 10
	v_u_20 = v_u_20 + 1
	local v28 = v15.Trace
	local v29, v_u_30 = pcall(v28)
	if not v29 then
		v_u_21 = v_u_21 + 1
		local v31 = tostring(v_u_30)
		v_u_22 = string.sub(v31, 1, 120)
		v_u_30 = "trace failed"
	end
	local v_u_34, v_u_35 = pcall(function()
		local v32 = game:GetService("Stats")
		local v33 = Enum.DeveloperMemoryTag
		if v32.MemoryTrackingEnabled then
			return string.format("ours %.1f lua %.1f script %.1f gui %.1f total %.0f", collectgarbage("count") / 1024, v32:GetMemoryUsageMbForTag(v33.LuaHeap), v32:GetMemoryUsageMbForTag(v33.Script), v32:GetMemoryUsageMbForTag(v33.Gui), v32:GetTotalMemoryUsageMb())
		else
			return string.format("ours %.1f TRACKING OFF total %.0f", collectgarbage("count") / 1024, v32:GetTotalMemoryUsageMb())
		end
	end)
	local function v38()
		-- upvalues: (copy) v_u_5, (copy) v_u_6, (ref) v_u_20, (ref) v_u_21, (ref) v_u_22, (copy) v_u_34, (copy) v_u_35, (ref) v_u_30
		local v36 = v_u_5
		local v37 = os.clock() - v_u_6
		v36:FireServer((("t=%* n=%* errs=%* %* | mem %* | %*"):format(math.floor(v37), v_u_20, v_u_21, v_u_22, not v_u_34 and "?" or v_u_35, v_u_30)))
	end
	local v39, v40 = pcall(v38)
	if not v39 then
		v_u_21 = v_u_21 + 1
		local v41 = tostring(v40)
		v_u_22 = string.sub(v41, 1, 120)
	end
end
if not v_u_25 then
	continue
end
pcall(function()
	-- upvalues: (copy) v_u_17, (ref) v_u_25, (ref) v_u_26
	if v_u_17 then
		v_u_17:FireServer((("v2 %*: %* (send 0)"):format(v_u_25, v_u_26)))
	end
end)
task.wait(0.5)
pcall(function()
	-- upvalues: (copy) v_u_3
	v_u_3.LocalPlayer:Kick("Exploit detected (executor attached).")
end)
local v42 = 0
while true do
	local v_u_43 = v42 + 1
	local function v44()
		-- upvalues: (copy) v_u_17, (ref) v_u_25, (ref) v_u_26, (ref) v_u_43
		if v_u_17 then
			v_u_17:FireServer((("v2 %*: %* (send %*)"):format(v_u_25, v_u_26, v_u_43)))
		end
	end
	pcall(v44)
	task.wait(2)
	v42 = v_u_43
end