-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-12-22 21:55:24
-- Luau version 6, Types version 3
-- Time taken: 0.009838 seconds

if not game:IsLoaded() then
	game.Loaded:Wait()
end
task.wait(1)
local Chat_upvr = game:GetService("Chat")
local newproxy_result1_upvr = newproxy(true)
local function var4_upvr(...) -- Line 19
	warn("DETECTION LOG FROM CLIENT ANTICHEAT:")
	warn(...)
	warn("This detection is now disabled and wont appear again until rejoin.")
	warn("--------------------------")
end
Instance.new("BoolValue", Chat_upvr).Name = '\xFF'
local var6_upvw = false
getmetatable(newproxy_result1_upvr).__tostring = function() -- Line 28
	--[[ Upvalues[2]:
		[1]: var6_upvw (read and write)
		[2]: var4_upvr (readonly)
	]]
	for i = 1, 20 do
		local pcall_result1, pcall_result2 = pcall(getfenv, i)
		if pcall_result2 and pcall_result2.getgenv then
			var6_upvw = true
			var4_upvr("Detected 0x0 (Event Proxy, ENV takeover)")
		end
	end
	return ""
end
local var11_upvw = false
local BindableEvent_upvr = Instance.new("BindableEvent")
task.spawn(function() -- Line 41
	--[[ Upvalues[4]:
		[1]: var11_upvw (read and write)
		[2]: BindableEvent_upvr (readonly)
		[3]: newproxy_result1_upvr (readonly)
		[4]: var4_upvr (readonly)
	]]
	while task.wait() and not var11_upvw do
		BindableEvent_upvr:Fire({
			[newproxy_result1_upvr] = {};
		})
		_G = nil -- Setting global
		shared = nil -- Setting global
		if _G or shared then
			var4_upvr("Detected 0x1 type A | Global tables still exist after clearing")
			var11_upvw = true
		end
		local var14 = true
		local var15 = true
		if not var14 or not var15 then
			var4_upvr("Detected 0x1 type B | Global tables still exist after clearing")
			var11_upvw = true
		end
		if type(var14) ~= "boolean" or type(var15) ~= "boolean" then
			var4_upvr("Detected 0x1 type C | Global tables still exist after clearing")
			var11_upvw = true
		end
		local var16 = true
		local var17 = true
		if not var16 or not var17 then
			var4_upvr("Detected 0x1 type B2 | Global tables still exist after clearing")
			var11_upvw = true
		end
		if type(var16) ~= "boolean" or type(var17) ~= "boolean" then
			var4_upvr("Detected 0x1 type C2 | Global tables still exist after clearing")
			var11_upvw = true
		end
	end
end)
local var19_upvw = false
local var20_upvw = false
local setmetatable_result1_upvr = setmetatable({}, {
	__mode = 'v';
})
task.spawn(function() -- Line 75
	--[[ Upvalues[5]:
		[1]: var19_upvw (read and write)
		[2]: var20_upvw (read and write)
		[3]: setmetatable_result1_upvr (readonly)
		[4]: Chat_upvr (readonly)
		[5]: var4_upvr (readonly)
	]]
	while true do
		local var22
		var22 = 0.01
		if not task.wait(var22) then break end
		if var19_upvw then break end
		var22 = var20_upvw
		var20_upvw = not var22
		var22 = {}
		setmetatable_result1_upvr[1] = var22
		local function INLINED() -- Internal function, doesn't exist in bytecode
			var22 = game:GetService("NetworkClient")
			return var22
		end
		if not var20_upvw or not INLINED() then
			var22 = Chat_upvr:FindFirstChild('\xFF')
		end
		setmetatable_result1_upvr[2] = var22
		while true do
			var22 = setmetatable_result1_upvr
			if var22[1] == nil then break end
			var22 = string.rep("ab", 2048)
			setmetatable_result1_upvr[3] = var22
			var22 = nil
			setmetatable_result1_upvr[3] = var22
			task.wait()
		end
		var22 = setmetatable_result1_upvr
		local var23
		if var22[2] ~= nil then
			var22 = "Detected"
			if var20_upvw then
				var23 = "0x2 (NetworkClient)"
			else
				var23 = "0x3 (Chat)"
			end
			var4_upvr(var22, var23)
			var19_upvw = true
			return
		end
	end
end)
wait(4)
if game:FindService("AuroraService") then
	var4_upvr("0x0 Hello.\nDexter Morgan.\n", game:GetService("AuroraService"):GetFullName())
end
if workspace:FindFirstChildWhichIsA("WireframeHandleAdornment") then
	var4_upvr("0x1 Hello.\nDexter Morgan.\n", workspace:FindFirstChildWhichIsA("WireframeHandleAdornment"):GetFullName())
end
