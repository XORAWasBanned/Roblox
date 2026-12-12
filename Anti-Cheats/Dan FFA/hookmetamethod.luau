-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-20 13:30:57
-- Luau version 6, Types version 3
-- Time taken: 0.001124 seconds

local BindableEvent_upvr = Instance.new("BindableEvent")
local newproxy_result1 = newproxy(true)
getmetatable(newproxy_result1).__tostring = function() -- Line 35
	--[[ Upvalues[1]:
		[1]: BindableEvent_upvr (readonly)
	]]
	for i = 1, 20 do
		local pcall_result1, pcall_result2 = pcall(getfenv, i)
		if pcall_result1 and pcall_result2 and pcall_result2.getgenv then
        print(1)
		end
	end
	return ""
end
while true do
	BindableEvent_upvr:Fire({
		[newproxy_result1] = {};
	})
	task.wait(0.1)
end
