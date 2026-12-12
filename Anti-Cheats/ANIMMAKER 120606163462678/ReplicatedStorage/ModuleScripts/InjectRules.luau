-- Path: ReplicatedStorage.Game.Codec.InjectRules
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
return table.freeze({
	["Foreign"] = function(p1, p2, p3) -- name: Foreign
		if string.find(string.lower(p2), "loadstring", 1, true) then
			return true
		end
		if p1 then
			return false
		end
		local v4 = p3.Inject.Errors
		for _, v5 in v4.Core do
			if not p2:find(v5, 1, true) then
				continue
			end
			return false
		end
		for _, v6 in v4.Ours do
			if not p2:find(v6, 1, true) then
				continue
			end
			return false
		end
		return true
	end,
	["Engine"] = function(p7, p8) -- name: Engine
		for _, v9 in p7 do
			if v9 == p8 then
				return true
			end
			if v9 == "[C]" then
				continue
			end
			return false
		end
		return true
	end,
	["Positioned"] = function(p10) -- name: Positioned
		return p10:match("^[^\n]-:%d+: ") ~= nil
	end,
	["Jump"] = function(p11, p12) -- name: Jump
		local v13 = p12.Inject.Memory
		if #p11 < v13.Baseline + v13.Recent then
			return nil
		end
		local v14 = v13.Baseline
		local v15 = table.create(v14)
		for v16 = #p11 - v13.Recent - v13.Baseline + 1, #p11 - v13.Recent do
			local v17 = p11[v16]
			table.insert(v15, v17)
		end
		table.sort(v15)
		local v18 = (-1 / 0)
		for v19 = #p11 - v13.Recent + 1, #p11 do
			local v20 = p11[v19]
			v18 = math.max(v18, v20)
		end
		return v18 - v15[(#v15 + 1) // 2]
	end,
	["Spike"] = function(p21, p22, p23) -- name: Spike
		local v24 = p23.Inject.Memory
		local v25
		if v24.Gui > 0 and (v24.Lua > 0 and v24.Gui <= p21) then
			v25 = v24.Lua <= p22
		else
			v25 = false
		end
		return v25
	end,
	["HeapSpike"] = function(p26, p27) -- name: HeapSpike
		local v28 = p27.Inject.Memory
		local v29
		if v28.Heap > 0 then
			v29 = v28.Heap <= p26
		else
			v29 = false
		end
		return v29
	end
})