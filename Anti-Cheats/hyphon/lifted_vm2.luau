local function updateClientChecksum(getEnvironment, fallbackEnvironment)
	local raiseError = error
	local ok, failure = pcall(function()
		local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
		local byteCharacters = {}
		for index = 0, 255 do
			byteCharacters[index] = clientEnvironment.string.char(index)
		end

		local userId = clientEnvironment.game.Players.LocalPlayer.UserId
		local placeVersion = clientEnvironment.game.PlaceVersion
		clientEnvironment.DD2 = userId * placeVersion - clientEnvironment.DD1
	end)
	if not ok then
		raiseError("Ironbrew VM Error: \n" .. failure, 0)
	end
end
