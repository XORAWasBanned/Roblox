-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-20 13:31:09
-- Luau version 6, Types version 3
-- Time taken: 0.000898 seconds


local setmetatable_result1 = setmetatable({}, {
	__mode = 'v';
})
while task.wait() do
	setmetatable_result1[1] = {}
	setmetatable_result1[2] = game:GetService("NetworkClient")
	while setmetatable_result1[1] ~= nil do
		setmetatable_result1[3] = string.rep("ab", 100000000)
		setmetatable_result1[3] = nil
		task.wait()
	end
	if setmetatable_result1[2] ~= nil then
         print(1)
		return
	end
end
