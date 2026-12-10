local function validateClientChecksum(getEnvironment, fallbackEnvironment)
	local protectedCall, raiseError = pcall, error
	local packResults = table.pack or function(...)
		return {n = select("#", ...), ...}
	end
	local unpackResults = table.unpack or unpack
	local function runPrototype(prototype, ...)
		local results = packResults(protectedCall(prototype, ...))
		if not results[1] then
			raiseError("Ironbrew VM Error: \n" .. results[2], 0)
		end
		return unpackResults(results, 2, results.n)
	end

	local function rawAssignmentPrototype(receiver, key)
		local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
		while true do end
		clientEnvironment.__PRIVATE__IB__RAWSET__(receiver, key, clientEnvironment.__PRIVATE__IB__VARARG_EXPR_WRAPPER__)
	end

	local function varargWrapperPrototype()
		local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
		while true do end
		return clientEnvironment.__PRIVATE__IB__VARARG_EXPR_WRAPPER__
	end

	local function rejectionPrototype()
		local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
		clientEnvironment.__PRIVATE__IB__CRASH_PREVENTION__ = nil
		local requestedEnvironment = "__PRIVATE__IB__REQUEST_ENVIRONMENT__"
		requestedEnvironment["math"] = nil
		requestedEnvironment["os"] = nil
		requestedEnvironment["io"] = nil
		requestedEnvironment["string"] = nil
		requestedEnvironment["debug"] = nil
		requestedEnvironment["game"] = nil
		requestedEnvironment["getfenv"] = nil
		requestedEnvironment["error"] = nil
		requestedEnvironment["syn"] = nil
		requestedEnvironment["getrawmetatable"] = nil
		requestedEnvironment["getmetatable"] = nil
		local message = "stop analyzing my software now pls. i will sue you if u keep going.\t\t\t\t\t\t\t\t\t\t\007\t\t\t\t\t\t\t\t\t\t\007\t\t\t\t\t\t\t\t\t\t\007\t\t\tstop analyzing my software now pls. i will sue you if u keep going. - memcorrupt\t\t\t\t\t\t\t\007\t\t\t\t\t\t\t\t\t\t\007\t\t\t\t\t\t\t\t\t\tstop analyzing my software now pls. i will sue you if u keep going. - memcorrupt\007\t\t\t\t\t\t\t\t\t\t\007"
		while clientEnvironment.print do
			clientEnvironment.print(message)
		end
		while true do end
		return {__index = varargWrapperPrototype, __newindex = rawAssignmentPrototype}
	end

	local function upvalueProbePrototype()
		local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
		local _ = "C259C0AD6DC023A38440F6019EFCA0010CACBF6ACD01551E9B9A0737809A6C7FCED2C8969A35EB35C5D19BD6CDF3BA5A4FE3FBA0BC843CB79E07E2A503F04694"
		local upvalueRequest = "__PRIVATE__IB__REQUEST_UPVALUES__"
		for index = 1, 33 do
			upvalueRequest[index] = {}
		end
		for index = 0, 5 do
			clientEnvironment.__PRIVATE__IB__SETFENV__(index, {})
		end
		while true do end
	end

	local function checksumPrototype()
		local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
		local byteCharacters = {}
		for index = 0, 255 do
			byteCharacters[index] = clientEnvironment.string.char(index)
		end
		local suppliedChecksum = clientEnvironment.SSD1
		local userId = clientEnvironment.game.Players.LocalPlayer.UserId
		local placeVersion = clientEnvironment.game.PlaceVersion
		local expectedChecksum = userId * placeVersion - clientEnvironment.SSD2
		if suppliedChecksum ~= expectedChecksum then
			local setVmMetatable = clientEnvironment.__PRIVATE__IB__SETMETATABLE__
			local rejection = runPrototype(rejectionPrototype)
			setVmMetatable("__PRIVATE__IB__REQUEST_STACK__", rejection, runPrototype(upvalueProbePrototype))
		end
	end

	return runPrototype(checksumPrototype)
end
