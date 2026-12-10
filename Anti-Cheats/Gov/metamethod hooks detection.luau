local Secure = {pcall = pcall, pairs = pairs, tostring = tostring, getfenv = getfenv, table = table, debug = debug}
local localEnvironment = Secure.getfenv() -- Initially we create a fundamental local table where unspoiled functions will be stored, mainly getfenv().

local function checkStack(checkName) -- Basically all the thankful work with the checkstack function, we check our global environment fenv(), it should always be empty, with hooks and eternal scanning of all levels of the stack, in our case up to level 20, we expect to getfenv() empty, but env leak!!!!!! happens. And we catch inside getfenv() a lot of new exploit functions that have moved from the exploit environment to the normal luau environment.
	for i = 0, 20 do 
		local s, fenv = Secure.pcall(Secure.getfenv, i)
		if s and fenv and fenv ~= localEnvironment then
			local keys = {}
			for key in Secure.pairs(fenv) do Secure.table.insert(keys, Secure.tostring(key)) end
			if #keys > 0 then 
				print("C-Hook (" .. checkName .. "): Malicious Env @ L" .. i .. " | Populated: " .. Secure.table.concat(keys, ", "))
				return true
			end
		end
	end
	return false
end

task.spawn(function()
	local p1, p2 = newproxy(true), newproxy(true)
	local metamethods = {
		__namecall = function() return workspace:__z() end, __index = function() return  workspace.__z end, -- It's basically all iteration for decoys, since no such methods exist and it's a fatal error for the luau engine.
		__newindex = function() workspace.__z = true end, __add = function() return p1 + p2 end,
		__sub = function() return p1 - p2 end, __mul = function() return p1 * p2 end,
		__div = function() return p1 / p2 end, __mod = function() return p1 % p2 end,
		__pow = function() return p1 ^ p2 end, __unm = function() return -p1 end,
		__concat = function() return p1 .. p2 end, __len = function() return #p1 end,
		__eq = function() return p1 == p2 end, __lt = function() return p1 < p2 end,
		__le = function() return p1 <= p2 end, __call = function() return p1() end,
		__tostring = function() return tostring(p1) end, __iter = function() for _ in p1 do break end end
	}

	while task.wait(0.1) do
		for name, trigger in pairs(metamethods) do xpcall(trigger, function() checkStack(name) end) end


		xpcall(function() Secure.table.remove("not a table") end, function() checkStack("table.remove") end)

		xpcall(function() math.sqrt("not a number") end, function() checkStack("math.sqrt") end)
		xpcall(function() math.abs(nil) end, function() checkStack("math.abs") end)
	end
end)