-- Path: ReplicatedStorage.Game.Client.Runtime.KickNotice
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_13 = {
	["Valid"] = function(p2) -- name: Valid
		if type(p2) ~= "string" or (#p2 < 3 or #p2 > 20) then
			return false
		end
		if string.find(p2, "^[%w_]+$") == nil or (string.find(p2, "^_") or string.find(p2, "_$")) then
			return false
		end
		local _, v3 = string.gsub(p2, "_", "")
		return v3 <= 1
	end,
	["new"] = function(p_u_4) -- name: new
		-- upvalues: (copy) v_u_1, (copy) v_u_13
		local v5 = v_u_1.new()
		local v_u_6 = p_u_4.shared.Notice
		local function v_u_10(p7) -- name: show
			-- upvalues: (ref) v_u_13, (copy) v_u_6, (copy) p_u_4
			if not v_u_13.Valid(p7) then
				return false
			end
			local v8 = string.format(v_u_6.Text, p7)
			local v9 = p_u_4.channel()
			if v9 then
				v9:DisplaySystemMessage((("<font color=\"%*\">%*</font>"):format(v_u_6.Color, v8)))
			else
				p_u_4.legacy(v8, Color3.fromHex(v_u_6.Color))
			end
			return true
		end
		v5.Add(p_u_4.event:Connect(function(p11)
			-- upvalues: (copy) v_u_10
			local v12 = v_u_10
			pcall(v12, p11)
		end))
		return table.freeze({
			["Show"] = v_u_10,
			["Destroy"] = v5.Destroy
		})
	end
}
return table.freeze(v_u_13)