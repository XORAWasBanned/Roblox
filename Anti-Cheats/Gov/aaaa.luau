local isMethamethodValid = function(metamethod)
	if not metamethod or type(metamethod) ~= "function" then return false end
	local sourcecheck = debug.info(metamethod, "s")
	local linecheck = debug.info(metamethod, "l")
	local namecheck = debug.info(metamethod, "n")
	local argcheck = debug.info(metamethod, "a") 
	return sourcecheck == "[C]" and linecheck == -1 and namecheck == "" and argcheck == 0
end

local Namer = function(Sigma)
	local Success, __nc = xpcall(function() return Sigma:Sigma() end, function() return debug.info(2, "f") end)
	--if Success or not __nc then return true end
    for i = 1, 198, 1 do
		__nc = coroutine.wrap(__nc)
		if not isMethamethodValid(__nc) then
			print("Metamethod")
		end
	end

	local sus, errorMsg = pcall(__nc)
	--if sus or not errorMsg then return true end

	local s, suspiciousMatch = pcall(function()
        
		return errorMsg:match("%u?%l?%d[%u%l%d_]+")
	end)

	if not s or suspiciousMatch then
		--print("Sus", not s, suspiciousMatch)
		return true
	end

	if errorMsg == "C stack overflow" or errorMsg ~= "missing argument #1 (Instance expected)" then
		print("C Stack", errorMsg)
		return true
	end
	return false
end

local namecall
xpcall(function() 
	game:xd() 
end,function() 
	namecall = debug.info(2,"f") 
end)

while task.wait(.1) do
	local Success, Result = pcall(namecall, 0)
	local Test = Namer(game)
	if Test then
		print("Detected Namer 1")
	end

	if Success or Result ~= "invalid argument #1 (Instance expected, got number)" then
		print("Detected Namer 2")
	end

	local success, err = xpcall(function()
		local check = game:Sigma()
		if check then
			print("Detected Namer 3 Check1")
		end
	end, function() end)
	
    if success or err then
        print(success)
		--print("Detected Namer 3 Check2")
	end
end

while task.wait(.1) do
    local success, err = xpcall(function()
        local check = game:Sigma() -- error()
        if check then
            print("Detected Namer 3 Check1")
        end
    end, function() 
        local tracer = debug.traceback(nil, 6)
        if tracer ~= "" then
        print(tracer)
            print("Trace2")
        end
    end)
    if success or err then
        print("Detected Namer 3 Check2")
    end
end