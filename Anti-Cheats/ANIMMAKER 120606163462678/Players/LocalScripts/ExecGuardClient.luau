-- Path: Players.TheRealX_ORA.PlayerScripts.ExecGuardClient
local v1 = game:GetService("Players").LocalPlayer
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("ExecGuardReport", 30)
local function v5() -- name: cycle
	local v3 = setmetatable({}, {
		["__mode"] = "v"
	})
	v3[1] = {}
	local v4 = os.clock()
	while v3[1] ~= nil and os.clock() - v4 < 20 do
		task.wait(0.2)
	end
end
local v6 = {
	"iuhteg",
	"ferenolc",
	"dohtematemkooh",
	"rotucexeyfitnedi",
	"tessamotsucteg",
	"snoitcennocteg",
	"rellackcehc",
	"erusolccwen",
	"vnegteg",
	"elifetirw",
	"dohtemllacemanteg",
	"elbatatemwarteg",
	"noitcnufkooh",
	"draobpilctes",
	"elifdaer",
	"elifsi",
	"cgteg",
	"ytitnedidaerhttes",
	"vnerteg",
	"vnesteg",
	"langiserif",
	"rotcetedkcilcerif",
	"erusolcrotucexesi",
	"ytitnedidaerhtteg",
	"elipmoced",
	"ecnatsnievas",
	"lerevomesuom",
	"tropelet_no_eueuq",
	"sserpmoc4zl",
	"edocetybtpircsteg",
	"pacspftes",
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
	"tseretnihcuoterif",
	"ytreporpneddihteg",
	"ytreporpneddihtes",
	"elbatpircstes",
	"elbatpircssi",
	"elbatatemwartes",
	"ylnodaertes",
	"ylnodaersi",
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
	"emanrotucexeteg",
	"draobpilcteg",
	"suidarnoitalumistes"
}
local function v11(p7) -- name: rnd
	local v8 = table.create(p7)
	for v9 = 1, p7 do
		local v10 = math.random
		v8[v9] = string.char(v10(97, 122))
	end
	return table.concat(v8)
end
local function v17(p12) -- name: build
	local v13 = #p12
	local v14 = table.create(v13)
	local v15 = collectgarbage("count")
	for v16 = 1, #p12 do
		v14[v16] = string.reverse(p12[v16])
	end
	return collectgarbage("count") - v15
end
local v18 = {}
local v19 = 0
while true do
	v5()
	v5()
	local v20 = #v6
	local v21 = table.create(v20)
	for v22, v23 in v6 do
		v21[v22] = v11(#v23)
	end
	local v24 = v17(v21)
	local v25 = v17(v6)
	if v24 >= 3 and v25 >= 0 then
		local v26 = v25 / v24
		local v27 = string.format
		local v28 = time()
		table.insert(v18, v27("t=%d %d/%dKB=%.2f", v28, v25, v24, v26))
		if #v18 > 8 then
			table.remove(v18, 1)
		end
		v19 = v26 > 0.34 and 0 or v19 + 1
		if v19 >= 3 then
			if v2 then
				v2:FireServer(table.concat(v18, "; "))
			end
			task.wait(1)
			v1:Kick("Exploit detected (executor attached).")
			return
		end
	end
	task.wait(1)
end