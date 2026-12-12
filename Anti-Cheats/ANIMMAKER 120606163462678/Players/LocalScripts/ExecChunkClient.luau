-- Path: Players.TheRealX_ORA.PlayerScripts.ExecChunkClient
local v1 = game:GetService("LogService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = { "CoreGui%.%d+[%.:]", "Modules%.Common%.Locales" }
local v_u_4 = v2:WaitForChild("ExecGuardReport", 30)
local v_u_5 = v2:FindFirstChild("ExecGuardTrace")
local v_u_6 = false
local v_u_7 = false
local function v_u_20(p8) -- name: parse
	local v9 = string.find(p8, "CoreGui%.%d+")
	if v9 == nil then
		return ""
	end
	local v10 = string.sub(p8, v9)
	local v11 = string.match(v10, "^CoreGui%.(%d+)") or "?"
	local v12, v13, v14 = string.match(v10, "^(.-):(%d+): (.*)$")
	local v15 = v12 or v10
	local v16 = string.match(v15, "[Ll]oadstring%.loadstring:[%d:]*(.*)$")
	local v17
	if v16 then
		v17 = "loadstring " .. (v16 == "" and "(no name)" or v16)
	else
		v17 = "run " .. (string.match(v15, "^CoreGui%.%d+%.(%d+)") or "?")
	end
	local v18
	if v14 then
		v18 = string.match(v14, "global \'([^\']+)\'")
	else
		v18 = v14
	end
	local v19 = string.format(" | pid %s | %s | line %s | wanted %s | %s", v11, string.sub(v17, 1, 80), v13 or "?", not v18 and "-" or string.reverse(v18) .. " (reversed)", (string.sub(v14 or v10, 1, 120)))
	return string.gsub(v19, "[^ -~]", "?")
end
local function v_u_36(p_u_21) -- name: check
	-- upvalues: (ref) v_u_6, (ref) v_u_7, (copy) v_u_5, (copy) v_u_3, (copy) v_u_20, (copy) v_u_4
	if not v_u_6 and type(p_u_21) == "string" then
		if not v_u_7 and (string.find(p_u_21, "non%-RobloxScript module from a RobloxScript") and not string.find(p_u_21, "CoreGui%.RobloxGui")) then
			v_u_7 = true
			local function v25()
				-- upvalues: (ref) v_u_5, (copy) p_u_21
				if v_u_5 then
					local v22 = v_u_5
					local v23 = p_u_21
					local v24 = string.gsub(v23, "[^ -~]", "?")
					v22:FireServer("v2 PermissionText (log only): " .. string.sub(v24, 1, 200))
				end
			end
			pcall(v25)
		end
		for _, v26 in v_u_3 do
			local v27 = string.find(p_u_21, v26)
			if not v27 then
				continue
			end
			v_u_6 = true
			local v28 = string.gsub(p_u_21, "[^ -~]", "?")
			local v29 = v27 - 20
			local v30 = math.max(1, v29)
			local v31 = v27 + 80
			local v_u_32 = "v2 ExecChunk: " .. string.sub(v28, v30, v31) .. v_u_20(p_u_21)
			local function v33()
				-- upvalues: (ref) v_u_5, (copy) v_u_32
				if v_u_5 then
					v_u_5:FireServer(v_u_32)
				end
			end
			pcall(v33)
			task.spawn(function()
				-- upvalues: (ref) v_u_4, (copy) v_u_32
				for v_u_34 = 1, 30 do
					local function v35()
						-- upvalues: (ref) v_u_4, (ref) v_u_32, (copy) v_u_34
						if v_u_4 then
							v_u_4:FireServer(v_u_32 .. (" (send %*)"):format(v_u_34))
						end
					end
					pcall(v35)
					task.wait(2)
				end
			end)
			return
		end
	end
end
v1.MessageOut:Connect(function(p37)
	-- upvalues: (copy) v_u_36
	v_u_36(p37)
end)
for _, v38 in v1:GetLogHistory() do
	v_u_36(v38.message)
end