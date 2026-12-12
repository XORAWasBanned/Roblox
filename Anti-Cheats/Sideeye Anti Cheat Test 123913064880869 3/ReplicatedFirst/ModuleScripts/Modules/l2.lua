-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.l2
-- GUI fingerprinting, custom asset / PreloadAsync scanning, and character body-mover injection checks

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local ContentProvider = game:GetService("ContentProvider")

local Shared = require(script.Parent.Parent.Shared.u5)

local GuiAndAssetScanner = {}

local hasCoreGui, CoreGui = pcall(game.GetService, game, "CoreGui")
if not hasCoreGui then
	CoreGui = nil
end

local TEXT_CLASSES = {
	TextLabel = true,
	TextButton = true,
	TextBox = true,
}

local function noop() end
local beatCoreScan = noop
local beatGuiScan = noop
local rng = Random.new()

local function getPlayerNamesLower(): { string }
	local names = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		local user = string.lower(plr.Name)
		local display = string.lower(plr.DisplayName)
		if #user >= 3 then
			table.insert(names, user)
		end
		if display ~= user and #display >= 3 then
			table.insert(names, display)
		end
	end
	return names
end

local function containsPlayerName(text: string, playerNames: { string }): boolean
	for _, name in ipairs(playerNames) do
		if string.find(text, name, 1, true) then
			return true
		end
	end
	return false
end

local BODY_MOVER_CLASSES = {
	BodyVelocity = true,
	BodyGyro = true,
	BodyPosition = true,
	BodyAngularVelocity = true,
	BodyThrust = true,
	LinearVelocity = true,
	AngularVelocity = true,
	AlignPosition = true,
	AlignOrientation = true,
	VectorForce = true,
}

local function toLowerSet(list: { any }?): { [string]: boolean }
	local set = {}
	for _, item in ipairs(list or {}) do
		set[string.lower(tostring(item))] = true
	end
	return set
end

local function compileGuiSignatures(fpCfg: any)
	local compiled = {}
	for idx, sig in ipairs(fpCfg.Signatures or {}) do
		local strongTexts = {}
		for _, txt in ipairs(sig.StrongTexts or {}) do
			table.insert(strongTexts, string.lower(txt))
		end

		local keywordRules = {}
		for _, kw in ipairs(sig.Keywords or {}) do
			local escaped = string.gsub(string.lower(kw), "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
			table.insert(keywordRules, { "%f[%w]" .. escaped .. "%f[%W]", 1 })
		end
		for _, skw in ipairs(sig.StrongKeywords or {}) do
			local escaped = string.gsub(string.lower(skw), "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
			table.insert(keywordRules, { "%f[%w]" .. escaped .. "%f[%W]", 2 })
		end

		compiled[idx] = {
			strong = strongTexts,
			texts = toLowerSet(sig.Texts),
			names = toLowerSet(sig.Names),
			min = sig.MinScore or 6,
			strongNames = toLowerSet(sig.StrongNames),
			keywords = keywordRules,
			minKw = sig.MinKeywords or 3,
			minElems = math.max(1, sig.MinElements or 3),
			verifyOwner = sig.VerifyOwner == true,
		}
	end
	return compiled
end

local function evaluateGui(gui: Instance, signatures: { any }, skipKeywords: boolean): (number?, string?)
	local ok, descendants = pcall(gui.GetDescendants, gui)
	if not ok then
		return nil, nil
	end

	local cachedPlayerNames: { string }? = nil

	for sigIdx, sig in ipairs(signatures) do
		if sig.strongNames[string.lower(gui.Name)] then
			return sigIdx, ('gui name "%s"'):format(string.sub(gui.Name, 1, 40))
		end

		local seenNames = {}
		local seenKwIndices = {}
		local seenTexts = {}
		local matchedElemCount = 0
		local matchedSamples = {}
		local layoutScore = 0
		local keywordScore = 0

		for _, desc in ipairs(descendants) do
			local lowerName = string.lower(desc.Name)
			if sig.strongNames[lowerName] then
				return sigIdx, ('element "%s"'):format(string.sub(desc.Name, 1, 40))
			end

			if sig.names[lowerName] and not seenNames[lowerName] then
				seenNames[lowerName] = true
				layoutScore += 1
			end

			if not TEXT_CLASSES[desc.ClassName] then
				continue
			end

			local text = (desc :: any).Text
			if desc.ClassName == "TextBox" and (desc :: TextBox).PlaceholderText ~= "" then
				text = text .. "\n" .. (desc :: TextBox).PlaceholderText
			end

			local lowerText = string.lower(text)
			for _, strongSubstr in ipairs(sig.strong) do
				if string.find(lowerText, strongSubstr, 1, true) then
					return sigIdx, ('text "%s"'):format(string.sub(text, 1, 40))
				end
			end

			if sig.texts[lowerText] and not seenTexts[lowerText] then
				seenTexts[lowerText] = true
				layoutScore += 1
			end

			if skipKeywords or #sig.keywords == 0 or #text > 48 then
				continue
			end

			local safeFromPlayerName: boolean? = nil
			local anyKwMatched = false
			for kwIdx, rule in ipairs(sig.keywords) do
				if not seenKwIndices[kwIdx] and string.find(lowerText, rule[1]) then
					if safeFromPlayerName == nil then
						cachedPlayerNames = cachedPlayerNames or getPlayerNamesLower()
						safeFromPlayerName = not containsPlayerName(lowerText, cachedPlayerNames)
					end
					if not safeFromPlayerName then
						break
					end

					seenKwIndices[kwIdx] = true
					keywordScore += rule[2]
					table.insert(matchedSamples, string.gsub(string.sub(text, 1, 24), "%s+", " "))
					anyKwMatched = true
				end
			end

			if anyKwMatched then
				matchedElemCount += 1
			end
		end

		if #sig.keywords > 0 and keywordScore >= sig.minKw and matchedElemCount >= sig.minElems then
			return sigIdx, ("cheat terms (score %d): %s"):format(
				keywordScore,
				table.concat(matchedSamples, ", ", 1, math.min(#matchedSamples, 5))
			)
		elseif #sig.keywords == 0 and layoutScore >= sig.min then
			return sigIdx, ("layout match %d/%d"):format(layoutScore, sig.min)
		end
	end

	return nil, nil
end

local function watchPlayerGuis(
	report: (number, number, string?, string?) -> (),
	fpCfg: any,
	networkMod: any,
	allowedGuiNames: { string }?
)
	local lp = Players.LocalPlayer
	if not lp then
		return
	end

	local allowedSet = {}
	for _, name in ipairs((type(allowedGuiNames) == "table") and allowedGuiNames or {}) do
		allowedSet[tostring(name)] = true
	end

	local signatures = compileGuiSignatures(fpCfg)
	if #signatures == 0 then
		return
	end

	local playerGui = lp:WaitForChild("PlayerGui", 30)
	if not playerGui then
		return
	end

	local pendingChecks = {}
	local starterClones = setmetatable({}, { __mode = "v" })

	local TEST_PANEL_ALLOWED_ELEMENTS = {
		TogglePill = true,
		TitleLabel = true,
		StatusLabel = true,
		TextLabel = true,
		TextButton = true,
	}

	local function isLegitimateStarterGuiClone(gui: Instance): boolean
		local template = StarterGui:FindFirstChild(gui.Name)
		if not template or template.ClassName ~= gui.ClassName then
			return false
		end

		local existing = starterClones[gui.Name]
		if existing and existing ~= gui and existing.Parent == playerGui then
			return false
		end

		local templateScript = template:FindFirstChildWhichIsA("BaseScript", true)
		if templateScript then
			local clonedScript = gui:FindFirstChild(templateScript.Name, true)
			if not clonedScript or clonedScript.ClassName ~= templateScript.ClassName then
				return false
			end
		end

		local ok, descendants = pcall(gui.GetDescendants, gui)
		if ok then
			local isTestPanel = gui.Name == "SideeyeTestPanel"
			for _, desc in ipairs(descendants) do
				local lowerName = string.lower(desc.Name)
				for _, sig in ipairs(signatures) do
					if sig.strongNames[lowerName] and not template:FindFirstChild(desc.Name, true) then
						return false
					end
				end

				if isTestPanel and TEXT_CLASSES[desc.ClassName] then
					if desc.ClassName == "TextBox" or not TEST_PANEL_ALLOWED_ELEMENTS[desc.Name] then
						return false
					end
					if (desc.Name == "TextLabel" or desc.Name == "TextButton")
						and not (desc.Parent and desc.Parent.Name == "Scroll")
					then
						return false
					end
				end
			end
		end

		starterClones[gui.Name] = gui
		return true
	end

	local function inspectGui(gui: Instance)
		pendingChecks[gui] = nil
		if not gui.Parent then
			return
		end
		if networkMod and networkMod.isOwnGui and networkMod.isOwnGui(gui) then
			return
		end

		local hasStarterTemplate = StarterGui:FindFirstChild(gui.Name) ~= nil
		if hasStarterTemplate and isLegitimateStarterGuiClone(gui) then
			return
		end
		if gui.Name == "Freecam" and networkMod and networkMod.freecamAllowed() then
			return
		end

		local skipKeywords = false
		if allowedSet[gui.Name] then
			local duplicateCount = 0
			for _, child in ipairs(playerGui:GetChildren()) do
				if child.Name == gui.Name then
					duplicateCount += 1
				end
			end
			skipKeywords = (duplicateCount == 1)
		end

		local sigIdx, detail = evaluateGui(gui, signatures, skipKeywords)
		if not sigIdx or not detail then
			return
		end

		local displayName = hasStarterTemplate
			and (string.sub(gui.Name, 1, 32) .. " [Spoof]")
			or string.sub(gui.Name, 1, 40)

		local formattedDetail = ("%s\n%s"):format(displayName, detail)
		local requiresOwnerCheck = (signatures[sigIdx].verifyOwner or gui.Name == "SideeyeAdmin") and (not hasStarterTemplate)

		if fpCfg.Neutralize ~= false and not requiresOwnerCheck then
			pcall(gui.Destroy, gui)
		end

		local dedupeKey = requiresOwnerCheck and ("FP:%d:%s"):format(sigIdx, displayName) or ("FP:" .. sigIdx)
		report(Shared.CODES.FPRINT, sigIdx, formattedDetail, dedupeKey)
	end

	playerGui.DescendantAdded:Connect(function(desc)
		local topChild: Instance? = desc
		while topChild and topChild.Parent ~= playerGui do
			topChild = topChild.Parent
		end
		if topChild and not pendingChecks[topChild] then
			pendingChecks[topChild] = true
			task.delay(0.15, inspectGui, topChild)
		end
	end)

	task.spawn(function()
		while true do
			beatGuiScan()
			for _, child in ipairs(playerGui:GetChildren()) do
				if not pendingChecks[child] then
					pcall(inspectGui, child)
				end
			end
			task.wait(rng:NextNumber(2, 3))
		end
	end)
end

local function getRelativePath(inst: Instance, root: Instance): string
	local current = inst.Parent
	local parts = {}
	while current and current ~= root do
		table.insert(parts, 1, current.Name)
		current = current.Parent
	end
	return table.concat(parts, "/")
end

-- Asset Whitelisting & Custom Asset Scanning
local function buildAssetWhitelist(config: any)
	local detections = config and config.Detections
	local rawList = (detections and detections.KnownGuiAssets and detections.KnownGuiAssets.WhitelistedAssets)
		or (detections and detections.CustomAsset and detections.CustomAsset.WhitelistedAssets)

	if type(rawList) ~= "table" or #rawList == 0 then
		return nil
	end

	local idSet = {}
	local rawSet = {}

	for _, entry in ipairs(rawList) do
		if type(entry) == "number" then
			idSet[tostring(math.floor(entry))] = true
		elseif type(entry) == "string" and entry ~= "" then
			local lower = string.lower(entry)
			rawSet[lower] = true

			local assetId = string.match(lower, "^rbxassetid://(%d+)")
				or string.match(lower, "[?&]id=(%d+)")
				or string.match(lower, "^(%d+)$")
			if assetId then
				idSet[assetId] = true
			end

			local localPath = string.match(lower, "^rbxasset://(.+)$")
			if localPath then
				local normalized = string.gsub(string.gsub(localPath, "\\", "/"), "^/+", "")
				rawSet[normalized] = true
				rawSet["rbxasset://" .. normalized] = true
			end
		end
	end

	return {
		idSet = idSet,
		rawSet = rawSet,
	}
end

local function isWhitelistedAsset(assetUri: any, whitelist: any): boolean
	if not whitelist or type(assetUri) ~= "string" or assetUri == "" then
		return false
	end

	local lower = string.lower(assetUri)
	if whitelist.rawSet[lower] then
		return true
	end

	local id = string.match(assetUri, "[?&]id=(%d+)")
		or string.match(assetUri, "^rbxassetid://(%d+)")
		or string.match(assetUri, "%d%d%d+")
	if id and whitelist.idSet[id] then
		return true
	end

	local localPath = string.match(lower, "^rbxasset://(.+)$")
	if localPath then
		local normalized = string.gsub(string.gsub(localPath, "\\", "/"), "^/+", "")
		if whitelist.rawSet[normalized] then
			return true
		end
	end

	return false
end

local function buildSignatureIconMap(config: any): { [string]: number }?
	local fpCfg = config.Detections.GuiFingerprint
	if not (fpCfg and fpCfg.Enabled) then
		return nil
	end

	local whitelist = buildAssetWhitelist(config)
	local iconMap = {}
	local hasAny = false

	for idx, sig in ipairs(fpCfg.Signatures or {}) do
		for _, iconId in ipairs(sig.IconIds or {}) do
			local idStr = tostring(iconId)
			if not (whitelist and whitelist.idSet[idStr]) then
				iconMap[idStr] = idx
				hasAny = true
			end
		end
	end

	return hasAny and iconMap or nil
end

local function getCustomAssetRules(config: any)
	local caCfg = config.Detections.CustomAsset
	if not (caCfg and caCfg.Enabled) then
		return nil
	end

	return {
		suspicious = toLowerSet(caCfg.SuspiciousRoots),
		allowed = toLowerSet(caCfg.AllowedRoots),
		knownFiles = toLowerSet(caCfg.KnownFiles),
		media = toLowerSet(caCfg.MediaExtensions),
		strict = caCfg.StrictMode == true,
		maxFiles = caCfg.MaxFilesListed or 6,
	}
end

local function classifyCustomAsset(assetUri: any, rules: any): (number?, string?, string?)
	if type(assetUri) ~= "string" then
		return nil, nil, nil
	end

	local relPath = string.match(assetUri, "^[Rr][Bb][Xx][Aa][Ss][Ss][Ee][Tt]://(.+)$")
	if not relPath then
		return nil, nil, nil
	end

	local normalized = string.gsub(string.gsub(relPath, "\\", "/"), "^/+", "")
	local rootFolder, filePath = string.match(normalized, "^([^/]+)/(.+)$")

	if not rootFolder then
		local ext = string.match(string.lower(normalized), "%.(%w+)$")
		if ext and rules.media[ext] then
			if rules.knownFiles[string.lower(normalized)] then
				return 5, "(root)", normalized
			elseif rules.strict then
				return 4, "(root)", normalized
			end
		end
		return nil, nil, nil
	end

	local lowerRoot = string.lower(rootFolder)
	if not rules.allowed[lowerRoot] then
		local fileName = string.lower(string.match(filePath, "([^/]+)$") or filePath)
		if rules.knownFiles[fileName] then
			return 5, rootFolder, filePath
		end
	end

	if string.match(lowerRoot, "^{?%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x}?$") then
		return 1, rootFolder, filePath
	elseif rules.suspicious[lowerRoot] then
		return 2, rootFolder, filePath
	elseif rules.strict and not rules.allowed[lowerRoot] then
		return 3, rootFolder, filePath
	end

	return nil, nil, nil
end

local function createAssetBatchScanner(config: any)
	local customRules = getCustomAssetRules(config)
	local iconMap = buildSignatureIconMap(config)
	if not (customRules or iconMap) then
		return nil
	end

	local whitelist = buildAssetWhitelist(config)
	local groupedFolders = {}
	local folderOrder = {}
	local matchedIcons = {}
	local iconOrder = {}

	return {
		add = function(assetUri: any)
			if isWhitelistedAsset(assetUri, whitelist) then
				return
			end

			if iconMap then
				local id = (type(assetUri) == "string")
					and (string.match(assetUri, "[?&]id=(%d+)") or string.match(assetUri, "^rbxassetid://(%d+)"))
					or nil
				local sigIdx = id and iconMap[id] or nil
				if sigIdx and not matchedIcons[sigIdx] then
					matchedIcons[sigIdx] = assetUri
					table.insert(iconOrder, sigIdx)
				end
			end

			if customRules then
				local kind, folder, file = classifyCustomAsset(assetUri, customRules)
				if kind and folder and file then
					local lowerFolder = string.lower(folder)
					local group = groupedFolders[lowerFolder]
					if not group then
						group = {
							kind = kind,
							folder = folder,
							files = {},
							seen = {},
						}
						groupedFolders[lowerFolder] = group
						table.insert(folderOrder, lowerFolder)
					end
					if file ~= "" and not group.seen[file] then
						group.seen[file] = true
						table.insert(group.files, file)
					end
				end
			end
		end,

		flush = function(findings: { any }, scanContext: string)
			for _, sigIdx in ipairs(iconOrder) do
				local uri = matchedIcons[sigIdx]
				local detail = ("CoreGui notification\nicon %s"):format(string.sub(uri, 1, 120))
				table.insert(findings, { Shared.CODES.FPRINT, sigIdx, detail, "FP:" .. sigIdx })
			end

			for _, lowerFolder in ipairs(folderOrder) do
				local group = groupedFolders[lowerFolder]
				local count = math.min(#group.files, customRules.maxFiles)
				local sampleFiles = table.create(count)
				for i = 1, count do
					sampleFiles[i] = group.files[i]
				end

				local detail = ("%s\n%s\n%d\n%s"):format(
					scanContext,
					group.folder,
					#group.files,
					table.concat(sampleFiles, "|")
				)
				table.insert(findings, {
					Shared.CODES.CASSET,
					group.kind,
					string.sub(detail, 1, Shared.EXTRA_MAX),
					"CA:" .. lowerFolder,
				})
			end
		end,
	}
end

local function scanPreloadAssets(instances: { Instance }, scanContext: string, config: any, findings: { any })
	local batch = createAssetBatchScanner(config)
	if not batch or #instances == 0 then
		return
	end

	pcall(ContentProvider.PreloadAsync, ContentProvider, instances, function(assetUri)
		batch.add(assetUri)
	end)
	batch.flush(findings, scanContext)
end

local function buildKnownAssetLookup(config: any): ({ [string]: number }?, { any }?, any)
	local knownCfg = config.Detections.KnownGuiAssets
	if not (knownCfg and knownCfg.Enabled) then
		return nil, nil, nil
	end

	local whitelist = buildAssetWhitelist(config)
	local lookup = {}
	for idx, assetId in ipairs(knownCfg.AssetIds) do
		local idStr = tostring(assetId)
		if not (whitelist and whitelist.idSet[idStr]) then
			lookup[idStr] = idx
		end
	end

	return lookup, knownCfg.AssetIds, whitelist
end

function GuiAndAssetScanner.scanGui(findings: { any }, config: any): { Instance }
	local imageInstances = {}
	local assetLookup, _, whitelist = buildKnownAssetLookup(config)
	if not assetLookup then
		return imageInstances
	end

	local lp = Players.LocalPlayer
	local playerGui = lp and lp:FindFirstChildOfClass("PlayerGui")
	if not playerGui then
		return imageInstances
	end

	for _, desc in ipairs(playerGui:GetDescendants()) do
		if desc:IsA("ImageLabel") or desc:IsA("ImageButton") then
			table.insert(imageInstances, desc)
			local img = desc.Image
			if not isWhitelistedAsset(img, whitelist) and type(img) == "string" then
				local id = string.match(img, "%d%d%d+")
				local idx = id and assetLookup[id] or nil
				if idx then
					table.insert(findings, { Shared.CODES.ASSET, idx })
				end
			end
		end
	end

	return imageInstances
end

function GuiAndAssetScanner.scanImages(images: { Instance }, findings: { any }, config: any)
	if type(images) == "table" and #images > 0 then
		scanPreloadAssets(images, "PreloadAsync_GuiImages[Actor1]", config, findings)
	end
end

function GuiAndAssetScanner.scanCache(findings: { any }, config: any)
	local assetLookup, assetIds, whitelist = buildKnownAssetLookup(config)
	if not (assetLookup and assetIds) then
		return
	end

	for idx, assetId in ipairs(assetIds) do
		if whitelist and whitelist.idSet[tostring(assetId)] then
			continue
		end

		local ok, status = pcall(ContentProvider.GetAssetFetchStatus, ContentProvider, "rbxassetid://" .. tostring(assetId))
		if ok and status == Enum.AssetFetchStatus.Success then
			table.insert(findings, { Shared.CODES.ASSET, idx })
		end
	end
end

function GuiAndAssetScanner.unified(instances: { Instance }, findings: { any }, config: any, scanContext: string?)
	local assetLookup, _, whitelist = buildKnownAssetLookup(config)
	local batch = createAssetBatchScanner(config)
	if not (assetLookup or batch) or #instances == 0 then
		return
	end

	pcall(ContentProvider.PreloadAsync, ContentProvider, instances, function(assetUri)
		if isWhitelistedAsset(assetUri, whitelist) then
			return
		end

		if assetLookup and type(assetUri) == "string" then
			local id = string.match(assetUri, "%d%d%d+")
			local idx = id and assetLookup[id] or nil
			if idx then
				table.insert(findings, { Shared.CODES.ASSET, idx })
			end
		end

		if batch then
			batch.add(assetUri)
		end
	end)

	if batch then
		batch.flush(findings, scanContext or "PreloadAsync_UnifiedScan")
	end
end

function GuiAndAssetScanner.playerGuiRoots(): { Instance }
	local lp = Players.LocalPlayer
	local playerGui = lp and lp:FindFirstChildOfClass("PlayerGui")
	return playerGui and { playerGui } or {}
end

local GUI_ROOT_CLASSES = {
	BillboardGui = true,
	SurfaceGui = true,
	ScreenGui = true,
}

function GuiAndAssetScanner.deepRoots(): { Instance }
	local roots = {}
	local ok, services = pcall(game.GetChildren, game)
	if ok then
		for _, svc in ipairs(services) do
			if #roots >= 4000 then
				break
			end
			pcall(function()
				if svc ~= CoreGui and svc.ClassName ~= "Players" then
					for _, desc in ipairs(svc:GetDescendants()) do
						if GUI_ROOT_CLASSES[desc.ClassName] then
							table.insert(roots, desc)
							if #roots >= 4000 then
								return
							end
						end
					end
				end
			end)
		end
	end

	if CoreGui then
		table.insert(roots, CoreGui)
	end
	return roots
end

function GuiAndAssetScanner.start(report: (number, number, string?, string?) -> (), config: any, networkMod: any)
	local detections = config.Detections
	local fpCfg = detections.GuiFingerprint

	beatCoreScan = Shared.claim(4) or noop
	beatGuiScan = Shared.claim(5) or noop

	if fpCfg and fpCfg.Enabled ~= false then
		local allowedNames = detections.GuiInjection and detections.GuiInjection.AllowedNames or nil
		task.spawn(watchPlayerGuis, report, fpCfg, networkMod, allowedNames)
	else
		task.spawn(function()
			while true do
				beatGuiScan()
				task.wait(3)
			end
		end)
	end

	local moverCfg = detections.ClientMover
	local lp = Players.LocalPlayer
	if moverCfg and moverCfg.Enabled and lp then
		local function watchCharacterBodyMovers(char: Model)
			if moverCfg.CheckMovers == false then
				return
			end
			char.DescendantAdded:Connect(function(desc)
				if BODY_MOVER_CLASSES[desc.ClassName] then
					task.delay(moverCfg.VerifyDelay or 0, function()
						if desc.Parent and desc:IsDescendantOf(char) then
							local relPath = getRelativePath(desc, char)
							local detail = ("%s\n%s\n%s"):format(desc.ClassName, relPath, desc.Name)
							report(
								Shared.CODES.MOVER,
								1,
								detail,
								("MV:%s:%s:%d"):format(relPath, desc.ClassName, os.clock() // 10)
							)
						end
					end)
				end
			end)
		end

		if lp.Character then
			watchCharacterBodyMovers(lp.Character)
		end
		lp.CharacterAdded:Connect(watchCharacterBodyMovers)
	end

	local caCfg = detections.CustomAsset
	local scanInterval = (caCfg and caCfg.ScanInterval) or 3
	task.spawn(function()
		task.wait(config.StartupDelay or 3)
		local scanRunning = false
		local scanContext = "PreloadAsync_CoreScan[Startup]"

		while true do
			beatCoreScan()
			if CoreGui and not scanRunning and caCfg and caCfg.Enabled ~= false then
				scanRunning = true
				task.spawn(function()
					local findings = {}
					pcall(scanPreloadAssets, { CoreGui }, scanContext, config, findings)
					for _, item in ipairs(findings) do
						report(item[1], item[2], item[3], item[4])
					end
					scanRunning = false
				end)
			end

			task.wait(math.max(scanInterval, 2))
			scanContext = "PreloadAsync_CoreScan[Periodic]"
		end
	end)
end

return table.freeze(GuiAndAssetScanner)
