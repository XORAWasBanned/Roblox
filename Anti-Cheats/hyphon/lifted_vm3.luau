local function checkDesktopClient(getEnvironment, fallbackEnvironment)
	local raiseError = error
	local ok, failure = pcall(function()
		local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
		local game = clientEnvironment.game
		local guiService = game.GetService(game, "GuiService")
		local isTenFootInterface = guiService.IsTenFootInterface(guiService)
		if isTenFootInterface then
			return
		end

		local placeId = clientEnvironment.game.PlaceId
		if placeId == 15124180230 then
			clientEnvironment.CHECK1 = true
		end
	end)
	if not ok then
		raiseError("Ironbrew VM Error: \n" .. failure, 0)
	end
end
