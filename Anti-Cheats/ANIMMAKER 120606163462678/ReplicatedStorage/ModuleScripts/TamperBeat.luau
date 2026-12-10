-- Path: ReplicatedStorage.Game.Client.Runtime.TamperBeat
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_2 = require("@game/ReplicatedStorage/Game/Codec/TamperRules")
return table.freeze({
	["new"] = function(p_u_3) -- name: new
		-- upvalues: (copy) v_u_1, (copy) v_u_2
		local v4 = v_u_1.new()
		local v_u_5 = ""
		local v_u_6 = 0
		local v_u_7 = 0
		local v_u_8 = false
		local function v_u_21() -- name: beat
			-- upvalues: (ref) v_u_7, (ref) v_u_8, (ref) v_u_6, (copy) p_u_3, (ref) v_u_2, (ref) v_u_5
			v_u_7 = 0
			v_u_8 = false
			v_u_6 = v_u_6 + 1
			local v9 = p_u_3.collect
			local v10, v11, v12, v13, v14 = pcall(v9)
			local v15, v16
			if v10 and type(v11) == "table" then
				local v17 = v_u_2.Pack
				local v18 = v_u_6
				local v19 = v_u_5
				v15, v16 = pcall(v17, v18, v19, v11, v12, v13, v14)
			else
				v15 = false
				v16 = nil
			end
			local v20 = p_u_3.send
			if not v15 then
				v16 = v_u_2.Pack(v_u_6, v_u_5, {})
			end
			v20(v16)
		end
		v4.Add(p_u_3.heartbeat:Connect(function(p22)
			-- upvalues: (ref) v_u_7, (copy) p_u_3, (ref) v_u_8, (ref) v_u_5, (copy) v_u_21
			v_u_7 = v_u_7 + p22
			local v23 = p_u_3.shared.Beat
			if v23 <= v_u_7 or v_u_8 and (v_u_5 ~= "" and v_u_7 >= v23 / 2 + 0.3) then
				v_u_21()
			end
		end))
		return table.freeze({
			["Token"] = function(p24) -- name: Token
				-- upvalues: (ref) v_u_5, (copy) v_u_21
				if type(p24) == "string" then
					local v25 = v_u_5 == ""
					v_u_5 = p24
					if v25 then
						v_u_21()
					end
				end
			end,
			["Soon"] = function() -- name: Soon
				-- upvalues: (ref) v_u_8
				v_u_8 = true
			end,
			["Destroy"] = v4.Destroy
		})
	end
})