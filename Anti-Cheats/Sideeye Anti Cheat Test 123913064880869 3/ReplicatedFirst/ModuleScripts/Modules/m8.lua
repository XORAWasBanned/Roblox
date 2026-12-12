-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.m8
-- Client networking (DH handshake, encrypted packet framing), trap decoy tree, and UI notices/polls/toasts

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local GuiService = game:GetService("GuiService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local TextChatService = game:GetService("TextChatService")

local Shared = require(script.Parent.Parent.Shared.u5)
local CrashModule = require(script.Parent:WaitForChild("f4"))

local NetworkAndUi = {}
local localPlayer = Players.LocalPlayer
local rng = Random.new()

local function randomHex(len: number): string
	local chars = table.create(len)
	for i = 1, len do
		local idx = rng:NextInteger(1, 16)
		chars[i] = string.sub("0123456789ABCDEF", idx, idx)
	end
	return table.concat(chars)
end

-- Decoy Trap subsystem
local trapArmed = false
local trapBuilding = false
local trapFolders = {}
local trapConfig = nil

local function buildTreeIterative(root: Instance, maxDepth: number, payload: string, counter: { n: number })
	local stack = { { root, 1 } }
	while #stack > 0 do
		local item = table.remove(stack)
		local parent, depth = item[1], item[2]
		if depth > maxDepth then
			continue
		end

		local configNode = Instance.new("Configuration")
		configNode.Name = "Node_" .. randomHex(10)

		local dataVal = Instance.new("StringValue")
		dataVal.Name = "Data_" .. randomHex(8)
		dataVal.Value = payload
		dataVal.Parent = configNode

		configNode.Parent = parent
		counter.n += 1
		if counter.n % 10 == 0 then
			task.wait()
		end

		if depth + 1 <= maxDepth then
			table.insert(stack, { configNode, depth + 1 })
		end
	end
end

local TrapApi = {}

function TrapApi.executePunishment(_player: Player, _reason: any)
	-- Server/external hook target
end

function TrapApi.configure(cfg: any)
	trapConfig = cfg
	local trapTable = (type(cfg) == "table") and cfg.Trap or false
	trapArmed = (type(trapTable) == "table") and (trapTable.Armed == true) or false

	if trapBuilding or #trapFolders > 0 then
		return
	end

	trapBuilding = true
	task.spawn(function()
		pcall(function()
			local payload = string.rep(randomHex(64), 4)
			local rootFolder = Instance.new("Folder")
			rootFolder.Name = Shared.camoName(rng)

			local sectorFolder = Instance.new("Folder")
			sectorFolder.Name = "Sector_1_" .. randomHex(8)
			buildTreeIterative(sectorFolder, 1, payload, { n = 0 })

			sectorFolder.Parent = rootFolder
			rootFolder.Parent = ReplicatedStorage
			table.insert(trapFolders, rootFolder)
		end)
		trapBuilding = false
	end)
end

function TrapApi.onDetection(reason: any): boolean
	if not trapArmed then
		return false
	end
	TrapApi.executePunishment(localPlayer, reason)
	return true
end

function TrapApi.isArmed(): boolean
	return trapArmed
end

function TrapApi.deactivate()
	for _, folder in ipairs(trapFolders) do
		pcall(function()
			folder:Destroy()
		end)
	end
	table.clear(trapFolders)
end

NetworkAndUi.Trap = table.freeze(TrapApi)

-- UI & Notice System
local ACCENT_RED = Color3.fromRGB(235, 28, 48)
local TEXT_LIGHT = Color3.fromRGB(238, 234, 230)

local ownGuis = setmetatable({}, { __mode = "k" })

function NetworkAndUi.isOwnGui(gui: Instance): boolean
	return ownGuis[gui] == true
end

local function createTextLabel(props: { [string]: any }, parent: Instance): TextLabel
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.TextScaled = true
	label.RichText = false
	label.AnchorPoint = Vector2.new(0.5, 0.5)
	label.Parent = parent

	for k, v in pairs(props) do
		label[k] = v
	end
	return label
end

local ScreenUi = {}

function ScreenUi.build(opts: any, instant: boolean?)
	local cfg = (type(opts) == "table") and opts or {}
	local msgText = tostring(cfg.Text or cfg.Message or "Sideeye see you...")

	local gui = Instance.new("ScreenGui")
	gui.Name = "SideeyeScreen"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 2147483647
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.ScreenInsets = Enum.ScreenInsets.None
	ownGuis[gui] = true

	local bg = Instance.new("Frame")
	bg.Name = "Background"
	bg.BorderSizePixel = 0
	bg.Active = true
	bg.Size = UDim2.fromScale(1, 1)
	bg.BackgroundColor3 = Color3.new(0, 0, 0)
	bg.BackgroundTransparency = instant and 0 or 1
	bg.Parent = gui

	local label = createTextLabel({
		Name = "Message",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromScale(0.85, 0.08),
		Font = Enum.Font.GothamMedium,
		Text = msgText,
		TextColor3 = Color3.fromRGB(245, 245, 245),
		TextTransparency = instant and 0 or 1,
	}, bg)

	local constraint = Instance.new("UITextSizeConstraint")
	constraint.MaxTextSize = 32
	constraint.Parent = label

	local sound = nil
	if type(cfg.SoundId) == "string" and cfg.SoundId ~= "" then
		sound = Instance.new("Sound")
		sound.Name = "Sting"
		sound.SoundId = cfg.SoundId
		sound.Volume = tonumber(cfg.Volume) or 1
		sound.Parent = gui
	end

	return {
		gui = gui,
		bg = bg,
		label = label,
		sound = sound,
	}
end

function ScreenUi.play(bundle: any, duration: number?)
	local dur = math.clamp(tonumber(duration) or 2, 0.8, 4)
	local start = os.clock()

	local blur = Instance.new("BlurEffect")
	blur.Size = 0
	blur.Parent = Workspace.CurrentCamera

	TweenService:Create(blur, TweenInfo.new(dur * 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = 24,
	}):Play()

	if bundle.sound then
		bundle.sound:Play()
	end

	TweenService:Create(bundle.bg, TweenInfo.new(dur * 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		BackgroundTransparency = 0,
	}):Play()

	local waitFade = dur * 0.12 - (os.clock() - start)
	if waitFade > 0 then
		task.wait(waitFade)
	end

	TweenService:Create(bundle.label, TweenInfo.new(dur * 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		TextTransparency = 0,
	}):Play()

	local waitEnd = dur - (os.clock() - start)
	if waitEnd > 0 then
		task.wait(waitEnd)
	end

	pcall(blur.Destroy, blur)
end

local screenShowing = false

function ScreenUi.show(opts: any)
	if screenShowing and (type(opts) ~= "table" or not opts.Force) then
		return
	end
	screenShowing = true

	local playerGui = localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
	if playerGui then
		local bundle = ScreenUi.build(opts, false)
		bundle.gui.Parent = playerGui
		ScreenUi.play(bundle, opts.Duration)
	end
end

function ScreenUi.toast(opts: any)
	local cfg = (type(opts) == "table") and opts or {}
	local text = tostring(cfg.Text or "Player removed")
	local reason = tostring(cfg.Reason or "Exploit Detected")
	local prefix = tostring(cfg.Prefix or "DETECTED  ·  ")

	pcall(function()
		local channels = TextChatService:FindFirstChild("TextChannels")
		local targetChannel = channels
			and (channels:FindFirstChild("RBXGeneral") or channels:FindFirstChildOfClass("TextChannel"))
		if targetChannel then
			targetChannel:DisplaySystemMessage(
				('<font color="#eb1c30"><b>[SIDEEYE]</b></font> <font color="#eeeae6">%s (%s)</font>'):format(text, reason)
			)
		end
	end)

	local playerGui = localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
	if not playerGui then
		return
	end

	local toastGui = playerGui:FindFirstChild("SideeyeToast")
	if not toastGui then
		toastGui = Instance.new("ScreenGui")
		toastGui.Name = "SideeyeToast"
		toastGui.ResetOnSpawn = false
		toastGui.IgnoreGuiInset = true
		toastGui.DisplayOrder = 2147483640
		toastGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		toastGui.Parent = playerGui
		ownGuis[toastGui] = true
	end

	local card = Instance.new("Frame")
	card.Name = "ToastCard"
	card.BackgroundTransparency = 0.08
	card.BorderSizePixel = 0
	card.AnchorPoint = Vector2.new(1, 0)
	card.Position = UDim2.new(1, 340, 0, 22)
	card.Size = UDim2.fromOffset(310, 68)
	card.BackgroundColor3 = Color3.fromRGB(14, 12, 14)
	card.Parent = toastGui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = card

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1.5
	stroke.Transparency = 0.25
	stroke.Color = ACCENT_RED
	stroke.Parent = card

	local bar = Instance.new("Frame")
	bar.BorderSizePixel = 0
	bar.Size = UDim2.new(0, 4, 1, -12)
	bar.Position = UDim2.fromOffset(6, 6)
	bar.BackgroundColor3 = ACCENT_RED
	bar.Parent = card

	local barCorner = Instance.new("UICorner")
	barCorner.CornerRadius = UDim.new(0, 4)
	barCorner.Parent = bar

	local header = createTextLabel({
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.fromOffset(18, 8),
		Size = UDim2.new(1, -26, 0, 16),
		Font = Enum.Font.GothamBlack,
		Text = "SIDEEYE ANTICHEAT",
		TextColor3 = ACCENT_RED,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, card)
	local headerMax = Instance.new("UITextSizeConstraint")
	headerMax.MaxTextSize = 13
	headerMax.Parent = header

	local bodyLabel = createTextLabel({
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.fromOffset(18, 25),
		Size = UDim2.new(1, -26, 0, 20),
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = TEXT_LIGHT,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, card)
	local bodyMax = Instance.new("UITextSizeConstraint")
	bodyMax.MaxTextSize = 15
	bodyMax.Parent = bodyLabel

	local subLabel = createTextLabel({
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.fromOffset(18, 45),
		Size = UDim2.new(1, -26, 0, 16),
		Font = Enum.Font.GothamMedium,
		Text = prefix .. string.upper(reason),
		TextColor3 = Color3.fromRGB(185, 175, 175),
		TextXAlignment = Enum.TextXAlignment.Left,
	}, card)
	local subMax = Instance.new("UITextSizeConstraint")
	subMax.MaxTextSize = 11
	subMax.Parent = subLabel

	TweenService:Create(card, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = UDim2.new(1, -20, 0, 22),
	}):Play()

	task.delay(4.5, function()
		if card.Parent then
			local slideOut = TweenService:Create(card, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = UDim2.new(1, 340, 0, 22),
			})
			slideOut:Play()
			slideOut.Completed:Wait()
			pcall(card.Destroy, card)
		end
	end)
end

-- Notice & Poll UI Helpers
local KIND_COLORS = {
	Announcement = Color3.fromRGB(91, 124, 255),
	Message = Color3.fromRGB(91, 124, 255),
	Warning = Color3.fromRGB(240, 169, 40),
	System = Color3.fromRGB(161, 161, 172),
}

local KIND_LABELS = {
	Announcement = "ANNOUNCEMENT",
	Message = "MESSAGE",
	Warning = "WARNING",
	System = "SERVER",
}

local LOCALE_STRINGS = {
	EN = {
		ok = "OK",
		votes = "%d votes",
		left = "%ds left",
		ended = "POLL CLOSED",
		timeUp = "Time's up",
		event = "Event",
	},
	TR = {
		ok = "Tamam",
		votes = "%d oy",
		left = "%d sn kaldı",
		ended = "OYLAMA SONA ERDİ",
		timeUp = "Süre doldu",
		event = "Etkinlik",
	},
}

local function parseHexOrDefault(hexStr: any, fallback: Color3): Color3
	if type(hexStr) == "string" then
		local ok, col = pcall(Color3.fromHex, hexStr)
		if ok and col then
			return col
		end
	end
	return fallback
end

local function buildPalette(opts: any, defaultAccent: Color3)
	local raw = (type(opts.Palette) == "table") and opts.Palette or {}
	return {
		Card = parseHexOrDefault(raw.Card, Color3.fromRGB(17, 17, 21)),
		CardTop = parseHexOrDefault(raw.CardTop, Color3.fromRGB(25, 25, 31)),
		Text = parseHexOrDefault(raw.Text, Color3.fromRGB(243, 243, 245)),
		Muted = parseHexOrDefault(raw.Muted, Color3.fromRGB(170, 170, 180)),
		Border = parseHexOrDefault(raw.Border, Color3.fromRGB(52, 52, 61)),
		Track = parseHexOrDefault(raw.Track, Color3.fromRGB(34, 34, 41)),
		Accent = parseHexOrDefault(raw.Accent, defaultAccent),
		Accent2 = parseHexOrDefault(raw.Accent2, defaultAccent),
		OnAccent = parseHexOrDefault(raw.OnAccent, Color3.new(1, 1, 1)),
		Dark = raw.Dark ~= false,
	}
end

local function getOrCreateNoticeGui(): ScreenGui?
	local playerGui = localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
	if not playerGui then
		return nil
	end

	local noticeGui = playerGui:FindFirstChild("SideeyeNotice")
	if not noticeGui then
		noticeGui = Instance.new("ScreenGui")
		noticeGui.Name = "SideeyeNotice"
		noticeGui.ResetOnSpawn = false
		noticeGui.IgnoreGuiInset = true
		noticeGui.DisplayOrder = 2147483600
		noticeGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		noticeGui.Parent = playerGui
		ownGuis[noticeGui] = true
	end
	return noticeGui
end

local function addPadding(parent: Instance, top: number, right: number?, bottom: number?, left: number?)
	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, top)
	pad.PaddingRight = UDim.new(0, right or top)
	pad.PaddingBottom = UDim.new(0, bottom or top)
	pad.PaddingLeft = UDim.new(0, left or right or top)
	pad.Parent = parent
end

local function addVerticalList(parent: Instance, spacing: number?, hAlign: Enum.HorizontalAlignment?)
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, spacing or 0)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.HorizontalAlignment = hAlign or Enum.HorizontalAlignment.Left
	layout.Parent = parent
end

local function createSurfaceFrame(parent: Instance, palette: any, props: { [string]: any }, radius: number?): Frame
	local frame = Instance.new("Frame")
	for k, v in pairs(props) do
		frame[k] = v
	end
	frame.Parent = parent
	frame.BackgroundColor3 = palette.Dark and Color3.fromRGB(12, 12, 16) or Color3.fromRGB(250, 250, 252)
	frame.BackgroundTransparency = palette.Dark and 0.16 or 0.08
	frame.BorderSizePixel = 0

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius or 14)
	corner.Parent = frame

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1
	stroke.Color = palette.Dark and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
	stroke.Transparency = palette.Dark and 0.88 or 0.9
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = frame

	return frame
end

local function applyAccentGradient(frame: Frame, palette: any, rotation: number?)
	frame.BackgroundColor3 = Color3.new(1, 1, 1)
	frame.BackgroundTransparency = 0
	frame.BorderSizePixel = 0

	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new(palette.Accent, palette.Accent2)
	grad.Rotation = rotation or 0
	grad.Parent = frame
end

local function createAutoText(parent: Instance, props: { [string]: any }): TextLabel
	local lbl = Instance.new("TextLabel")
	lbl.BackgroundTransparency = 1
	lbl.BorderSizePixel = 0
	lbl.TextWrapped = true
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Size = UDim2.new(1, 0, 0, 0)
	lbl.AutomaticSize = Enum.AutomaticSize.Y
	lbl.Parent = parent

	for k, v in pairs(props) do
		lbl[k] = v
	end
	return lbl
end

local function captureFadeTargets(root: Instance)
	local targets = {}
	local function add(obj: Instance)
		if obj:IsA("GuiObject") then
			table.insert(targets, { obj, "BackgroundTransparency", obj.BackgroundTransparency })
			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
				table.insert(targets, { obj, "TextTransparency", obj.TextTransparency })
			elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
				table.insert(targets, { obj, "ImageTransparency", obj.ImageTransparency })
			end
		elseif obj:IsA("UIStroke") then
			table.insert(targets, { obj, "Transparency", obj.Transparency })
		end
	end

	add(root)
	for _, desc in ipairs(root:GetDescendants()) do
		add(desc)
	end
	return targets
end

local function fadeInTargets(targets: { any }, duration: number)
	for _, item in ipairs(targets) do
		item[1][item[2]] = 1
	end
	for _, item in ipairs(targets) do
		TweenService:Create(item[1], TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			[item[2]] = item[3],
		}):Play()
	end
end

local function dismissGui(root: Instance, targets: { any }, duration: number?, onStart: ((number) -> ())?)
	if not root.Parent or root:GetAttribute("Closing") then
		return
	end
	root:SetAttribute("Closing", true)

	local dur = duration or 0.25
	for _, item in ipairs(targets) do
		if item[1].Parent then
			TweenService:Create(item[1], TweenInfo.new(dur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				[item[2]] = 1,
			}):Play()
		end
	end

	if onStart then
		onStart(dur)
	end

	task.delay(dur + 0.05, function()
		pcall(root.Destroy, root)
	end)
end

local function createProgressBar(parent: Instance, palette: any, duration: number?, layoutOrder: number?): (Frame, Frame)
	local track = Instance.new("Frame")
	track.Name = "Progress"
	track.BorderSizePixel = 0
	track.Size = UDim2.new(1, 0, 0, 4)
	track.BackgroundColor3 = palette.Track
	track.LayoutOrder = layoutOrder or 99
	track.Parent = parent

	local trackCorner = Instance.new("UICorner")
	trackCorner.CornerRadius = UDim.new(0, 2)
	trackCorner.Parent = track

	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.Size = UDim2.fromScale(1, 1)
	fill.Parent = track
	applyAccentGradient(fill, palette)

	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(0, 2)
	fillCorner.Parent = fill

	if duration then
		TweenService:Create(fill, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
			Size = UDim2.fromScale(0, 1),
		}):Play()
	end

	return track, fill
end

local THEMES = {
	Dark = {
		Bg = Color3.fromRGB(12, 12, 16),
		Alpha = 0.16,
		Line = Color3.new(1, 1, 1),
		LineAlpha = 0.88,
		Text = Color3.fromRGB(244, 244, 247),
		Muted = Color3.fromRGB(160, 160, 172),
	},
	Light = {
		Bg = Color3.fromRGB(250, 250, 252),
		Alpha = 0.08,
		Line = Color3.new(0, 0, 0),
		LineAlpha = 0.9,
		Text = Color3.fromRGB(22, 22, 28),
		Muted = Color3.fromRGB(98, 98, 110),
	},
}

local DURATION_PARAMS = {
	Card = { 4, 12, 20 },
	Banner = { 5, 15, 18 },
	Event = { 8, 25, 20 },
	Full = { 6, 25, 14 },
}

local BLUR_LEVELS = {
	Full = 14,
	Event = 6,
	Countdown = 6,
	Card = 6,
}

local activeBlur: BlurEffect? = nil
local blurRefCount = 0
local activeOverlays = {}

local function holdBlur(targetSize: number)
	blurRefCount += 1
	if not (activeBlur and activeBlur.Parent) then
		local blur = Instance.new("BlurEffect")
		blur.Name = "SideeyeNoticeBlur"
		blur.Size = 0
		blur.Parent = Lighting
		activeBlur = blur
	end

	TweenService:Create(activeBlur, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = math.max(activeBlur.Size, targetSize),
	}):Play()
end

local function releaseBlur()
	blurRefCount = math.max(0, blurRefCount - 1)
	local blur = activeBlur
	if blurRefCount == 0 and blur then
		TweenService:Create(blur, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = 0,
		}):Play()

		task.delay(0.4, function()
			if blurRefCount == 0 and blur.Parent then
				pcall(blur.Destroy, blur)
				if activeBlur == blur then
					activeBlur = nil
				end
			end
		end)
	end
end

local function getOrCreateOverlayStack(parent: ScreenGui): Frame
	local stack = parent:FindFirstChild("OverlayStack")
	if not stack then
		local ok, inset = pcall(GuiService.GetGuiInset, GuiService)
		local topInset = ok and inset.Y or 36

		stack = Instance.new("Frame")
		stack.Name = "OverlayStack"
		stack.BackgroundTransparency = 1
		stack.ZIndex = 10
		stack.AnchorPoint = Vector2.new(0.5, 0)
		stack.Position = UDim2.new(0.5, 0, 0, topInset + 14)
		stack.Size = UDim2.new(0.92, 0, 1, -(topInset + 28))
		stack.Parent = parent

		local sizeConstraint = Instance.new("UISizeConstraint")
		sizeConstraint.MaxSize = Vector2.new(540, math.huge)
		sizeConstraint.Parent = stack

		local layout = Instance.new("UIListLayout")
		layout.Padding = UDim.new(0, 10)
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Parent = stack
	end
	return stack
end

local function formatCountdown(seconds: number): string
	if seconds >= 3600 then
		return ("%d:%02d:%02d"):format(seconds // 3600, (seconds % 3600) // 60, seconds % 60)
	end
	return ("%02d:%02d"):format(seconds // 60, seconds % 60)
end

local function showOverlayNotice(opts: any, palette: any, headerText: string, bodyText: string, strings: any, mode: string?)
	local noticeGui = getOrCreateNoticeGui()
	if not noticeGui then
		return
	end

	local validModes = { Banner = true, Full = true, Countdown = true, Event = true }
	local resolvedMode = (mode and validModes[mode]) and mode or "Card"

	if activeOverlays[resolvedMode] then
		activeOverlays[resolvedMode](true)
	end

	local theme = palette.Dark and THEMES.Dark or THEMES.Light
	local isFull = resolvedMode == "Full"
	local isCountdown = resolvedMode == "Countdown"

	local countdownSeconds = nil
	if isCountdown then
		countdownSeconds = math.clamp(math.floor(tonumber(opts.Seconds) or 10), 1, 3600)
	end

	local backdrop: TextButton? = nil
	local container: Instance
	if isFull then
		backdrop = Instance.new("TextButton")
		backdrop.Name = "OverlayFull"
		backdrop.Text = ""
		backdrop.AutoButtonColor = false
		backdrop.Active = true
		backdrop.BackgroundTransparency = 1
		backdrop.BorderSizePixel = 0
		backdrop.ZIndex = 20
		backdrop.Size = UDim2.fromScale(1, 1)
		backdrop.BackgroundColor3 = Color3.new(0, 0, 0)
		backdrop.Parent = noticeGui

		TweenService:Create(backdrop, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundTransparency = palette.Dark and 0.5 or 0.65,
		}):Play()
		container = backdrop
	else
		container = getOrCreateOverlayStack(noticeGui)
	end

	local layoutOrder
	if resolvedMode == "Banner" then
		layoutOrder = -3
	elseif resolvedMode == "Countdown" then
		layoutOrder = -2
	elseif resolvedMode == "Event" then
		layoutOrder = -1
	else
		layoutOrder = math.floor(os.clock() * 10) % 100000000
	end

	local canvas = Instance.new("CanvasGroup")
	canvas.Name = "Overlay" .. resolvedMode
	canvas.BackgroundTransparency = 1
	canvas.GroupTransparency = 1
	canvas.BorderSizePixel = 0
	canvas.Size = UDim2.new(1, 0, 0, 0)
	canvas.AutomaticSize = Enum.AutomaticSize.Y
	canvas.ZIndex = 21
	canvas.LayoutOrder = layoutOrder
	canvas.Parent = container

	if isFull then
		canvas.AnchorPoint = Vector2.new(0.5, 0.5)
		canvas.Position = UDim2.fromScale(0.5, 0.45)
		canvas.Size = UDim2.new(0.9, 0, 0, 0)

		local constraint = Instance.new("UISizeConstraint")
		constraint.MaxSize = Vector2.new(560, math.huge)
		constraint.Parent = canvas
	end

	local scale = Instance.new("UIScale")
	scale.Scale = 0.96
	scale.Parent = canvas

	local panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.BorderSizePixel = 0
	panel.Size = UDim2.new(1, 0, 0, 0)
	panel.AutomaticSize = Enum.AutomaticSize.Y
	panel.BackgroundColor3 = theme.Bg
	panel.BackgroundTransparency = theme.Alpha
	panel.Parent = canvas

	local panelCorner = Instance.new("UICorner")
	panelCorner.CornerRadius = UDim.new(0, isFull and 18 or 14)
	panelCorner.Parent = panel

	local panelStroke = Instance.new("UIStroke")
	panelStroke.Thickness = 1
	panelStroke.Color = theme.Line
	panelStroke.Transparency = theme.LineAlpha
	panelStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	panelStroke.Parent = panel

	local padY = isFull and 22 or 14
	local padX = isFull and 24 or 16
	addPadding(panel, padY, padX, padY + 2, padX)
	addVerticalList(panel, isFull and 10 or 6, isCountdown and Enum.HorizontalAlignment.Center or nil)

	-- Top Header Row
	local topRow = Instance.new("Frame")
	topRow.Name = "Top"
	topRow.BackgroundTransparency = 1
	topRow.LayoutOrder = 1
	topRow.Size = UDim2.new(1, 0, 0, 20)
	topRow.Parent = panel

	local mark = Instance.new("Frame")
	mark.Name = "Mark"
	mark.Size = UDim2.fromOffset(20, 20)
	mark.Parent = topRow
	applyAccentGradient(mark, palette, 45)

	local markCorner = Instance.new("UICorner")
	markCorner.CornerRadius = UDim.new(0, 6)
	markCorner.Parent = mark

	createAutoText(mark, {
		Name = "Glyph",
		Text = "S",
		TextSize = 12,
		TextWrapped = false,
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
		TextColor3 = palette.OnAccent,
		TextXAlignment = Enum.TextXAlignment.Center,
		AutomaticSize = Enum.AutomaticSize.None,
		Size = UDim2.fromScale(1, 1),
	})

	createAutoText(topRow, {
		Name = "Head",
		Text = headerText,
		TextSize = 12,
		TextWrapped = false,
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
		TextColor3 = theme.Muted,
		TextTruncate = Enum.TextTruncate.AtEnd,
		AutomaticSize = Enum.AutomaticSize.None,
		Size = UDim2.new(1, -64, 1, 0),
		Position = UDim2.fromOffset(30, 0),
	})

	local closeBtn = Instance.new("TextButton")
	closeBtn.Name = "Close"
	closeBtn.Text = "×"
	closeBtn.TextSize = 20
	closeBtn.BackgroundTransparency = 1
	closeBtn.AutoButtonColor = false
	closeBtn.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium)
	closeBtn.TextColor3 = theme.Muted
	closeBtn.Size = UDim2.fromOffset(24, 24)
	closeBtn.AnchorPoint = Vector2.new(1, 0.5)
	closeBtn.Position = UDim2.new(1, 4, 0.5, 0)
	closeBtn.Parent = topRow

	-- Optional Title
	local titleText = nil
	if type(opts.Title) == "string" and opts.Title ~= "" then
		titleText = string.sub(opts.Title, 1, 80)
	elseif resolvedMode == "Event" then
		titleText = strings.event
	end

	if titleText then
		createAutoText(panel, {
			Name = "Title",
			Text = titleText,
			LayoutOrder = 2,
			FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
			TextSize = isFull and 26 or 19,
			TextColor3 = theme.Text,
			TextXAlignment = isCountdown and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
		})
	end

	-- Optional Countdown Digits
	local digitsLabel: TextLabel? = nil
	if countdownSeconds then
		digitsLabel = createAutoText(panel, {
			Name = "Digits",
			TextSize = 40,
			TextWrapped = false,
			LayoutOrder = 3,
			Text = formatCountdown(countdownSeconds),
			FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold),
			TextColor3 = theme.Text,
			TextXAlignment = Enum.TextXAlignment.Center,
			AutomaticSize = Enum.AutomaticSize.None,
			Size = UDim2.new(1, 0, 0, 46),
		})
	end

	-- Body Message
	local msgLabel = createAutoText(panel, {
		Name = "Message",
		Text = bodyText,
		TextTransparency = 0.06,
		LineHeight = 1.12,
		LayoutOrder = 4,
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium),
		TextSize = isFull and 18 or 16,
		TextColor3 = theme.Text,
		TextXAlignment = isCountdown and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
	})

	-- Progress Bar
	local progressTrack = Instance.new("Frame")
	progressTrack.Name = "Progress"
	progressTrack.BackgroundTransparency = 0.88
	progressTrack.BorderSizePixel = 0
	progressTrack.LayoutOrder = 5
	progressTrack.Size = UDim2.new(1, 0, 0, 2)
	progressTrack.BackgroundColor3 = theme.Line
	progressTrack.Parent = panel

	local trackCorner = Instance.new("UICorner")
	trackCorner.CornerRadius = UDim.new(0, 1)
	trackCorner.Parent = progressTrack

	local progressFill = Instance.new("Frame")
	progressFill.Name = "Fill"
	progressFill.Size = UDim2.fromScale(1, 1)
	progressFill.Parent = progressTrack
	applyAccentGradient(progressFill, palette)

	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(0, 1)
	fillCorner.Parent = progressFill

	local displayDuration
	if countdownSeconds then
		displayDuration = countdownSeconds
	else
		local params = DURATION_PARAMS[resolvedMode]
		local computed = tonumber(opts.Duration) or (params[1] + #bodyText / params[3])
		displayDuration = math.clamp(computed, params[1], params[2])
	end

	TweenService:Create(progressFill, TweenInfo.new(displayDuration, Enum.EasingStyle.Linear), {
		Size = UDim2.fromScale(0, 1),
	}):Play()

	local blurSize = BLUR_LEVELS[resolvedMode]
	if resolvedMode == "Card" and opts.Kind ~= "Announcement" then
		blurSize = nil
	end
	if blurSize then
		holdBlur(blurSize)
	end

	local isClosed = false
	local function close(fast: boolean?)
		if isClosed then
			return
		end
		isClosed = true

		if activeOverlays[resolvedMode] == close then
			activeOverlays[resolvedMode] = nil
		end

		local outDur = fast and 0.12 or 0.28
		TweenService:Create(canvas, TweenInfo.new(outDur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			GroupTransparency = 1,
		}):Play()
		TweenService:Create(scale, TweenInfo.new(outDur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Scale = 0.98,
		}):Play()

		if backdrop then
			TweenService:Create(backdrop, TweenInfo.new(outDur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundTransparency = 1,
			}):Play()
		end

		if blurSize then
			releaseBlur()
		end

		local targetToDestroy = backdrop or canvas
		task.delay(outDur + 0.05, function()
			pcall(targetToDestroy.Destroy, targetToDestroy)
		end)
	end

	if resolvedMode ~= "Card" then
		activeOverlays[resolvedMode] = close
	end

	closeBtn.Activated:Connect(function()
		close()
	end)
	closeBtn.MouseEnter:Connect(function()
		closeBtn.TextColor3 = theme.Text
	end)
	closeBtn.MouseLeave:Connect(function()
		closeBtn.TextColor3 = theme.Muted
	end)

	TweenService:Create(canvas, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		GroupTransparency = 0,
	}):Play()
	TweenService:Create(scale, TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Scale = 1,
	}):Play()

	if digitsLabel and countdownSeconds then
		local deadline = os.clock() + countdownSeconds
		task.spawn(function()
			local lastShown = countdownSeconds
			while not isClosed and canvas.Parent do
				local remaining = math.max(0, math.ceil(deadline - os.clock()))
				if remaining ~= lastShown then
					digitsLabel.Text = formatCountdown(remaining)
					if remaining <= 5 then
						digitsLabel.TextColor3 = palette.Accent
					end
					lastShown = remaining
				end
				if remaining <= 0 then
					break
				end
				task.wait(0.1)
			end

			if not isClosed then
				msgLabel.Text = strings.timeUp
				task.wait(3)
				close()
			end
		end)
	else
		task.delay(displayDuration, close)
	end
end

-- Interactive Poll UI
local activePolls = {}
local submitPollVote: ((number, number) -> ())? = nil

local function renderPollCounts(pollState: any, counts: { number }?)
	local totalVotes = 0
	for i = 1, #pollState.options do
		local val = counts and counts[i] or 0
		totalVotes += tonumber(val) or 0
	end

	for i, row in ipairs(pollState.rows) do
		local count = tonumber(counts and counts[i] or 0) or 0
		local ratio = (totalVotes > 0) and (count / totalVotes) or 0
		TweenService:Create(row.fill, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = UDim2.fromScale(ratio, 1),
		}):Play()
		row.pct.Text = ("%d%%"):format(math.floor(ratio * 100 + 0.5))
	end

	pollState.total.Text = pollState.ui.votes:format(totalVotes)
	pollState.counts = counts
end

local function showPollNotice(opts: any, palette: any, headerText: string, questionText: string, strings: any)
	local noticeGui = getOrCreateNoticeGui()
	local options = (type(opts.Options) == "table") and opts.Options or {}
	if not noticeGui or #options < 2 then
		return
	end

	local pollId = tonumber(opts.Id) or 0
	for id, existing in pairs(activePolls) do
		if existing.root.Parent then
			pcall(existing.root.Destroy, existing.root)
		end
		activePolls[id] = nil
	end

	local duration = math.clamp(math.floor(tonumber(opts.Seconds) or 30), 5, 600)
	local root = createSurfaceFrame(noticeGui, palette, {
		Name = "Poll",
		ZIndex = 6,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 20, 0.5, 0),
		Size = UDim2.fromOffset(370, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	}, 16)
	addPadding(root, 18, 18, 18, 18)
	addVerticalList(root, 10)

	local headLabel = createAutoText(root, {
		Name = "Head",
		Text = headerText,
		TextSize = 12,
		TextWrapped = false,
		LayoutOrder = 1,
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
		TextColor3 = palette.Accent,
	})

	createAutoText(root, {
		Name = "Question",
		Text = questionText,
		TextSize = 18,
		LayoutOrder = 2,
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
		TextColor3 = palette.Text,
	})

	local optionsContainer = Instance.new("Frame")
	optionsContainer.Name = "Options"
	optionsContainer.BackgroundTransparency = 1
	optionsContainer.LayoutOrder = 3
	optionsContainer.Size = UDim2.new(1, 0, 0, 0)
	optionsContainer.AutomaticSize = Enum.AutomaticSize.Y
	optionsContainer.Parent = root
	addVerticalList(optionsContainer, 6)

	local pollState = {
		id = pollId,
		root = root,
		options = options,
		rows = {},
		ui = strings,
		closed = false,
		head = headLabel,
		P = palette,
	}

	for idx, optionText in ipairs(options) do
		local btn = Instance.new("TextButton")
		btn.Name = "Option" .. idx
		btn.BorderSizePixel = 0
		btn.AutoButtonColor = false
		btn.Text = ""
		btn.ClipsDescendants = true
		btn.Size = UDim2.new(1, 0, 0, 42)
		btn.BackgroundColor3 = palette.Track
		btn.LayoutOrder = idx
		btn.Parent = optionsContainer

		local btnCorner = Instance.new("UICorner")
		btnCorner.CornerRadius = UDim.new(0, 10)
		btnCorner.Parent = btn

		local btnStroke = Instance.new("UIStroke")
		btnStroke.Thickness = 1
		btnStroke.Color = palette.Border
		btnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		btnStroke.Parent = btn

		local fill = Instance.new("Frame")
		fill.Name = "Fill"
		fill.Size = UDim2.fromScale(0, 1)
		fill.Parent = btn
		applyAccentGradient(fill, palette)
		fill.BackgroundTransparency = 0.72

		local fillCorner = Instance.new("UICorner")
		fillCorner.CornerRadius = UDim.new(0, 10)
		fillCorner.Parent = fill

		createAutoText(btn, {
			Name = "Label",
			TextSize = 15,
			TextWrapped = false,
			Text = string.sub(tostring(optionText), 1, 60),
			FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold),
			TextColor3 = palette.Text,
			TextTruncate = Enum.TextTruncate.AtEnd,
			AutomaticSize = Enum.AutomaticSize.None,
			Size = UDim2.new(1, -78, 1, 0),
			Position = UDim2.fromOffset(14, 0),
		})

		local pctLabel = createAutoText(btn, {
			Name = "Pct",
			Text = "0%",
			TextSize = 14,
			TextWrapped = false,
			FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
			TextColor3 = palette.Muted,
			TextXAlignment = Enum.TextXAlignment.Right,
			AutomaticSize = Enum.AutomaticSize.None,
			Size = UDim2.new(0, 56, 1, 0),
			Position = UDim2.new(1, -68, 0, 0),
		})

		pollState.rows[idx] = {
			button = btn,
			fill = fill,
			stroke = btnStroke,
			pct = pctLabel,
		}

		btn.Activated:Connect(function()
			if pollState.closed then
				return
			end
			pollState.voted = idx
			for rIdx, row in ipairs(pollState.rows) do
				row.stroke.Color = (rIdx == idx) and palette.Accent or palette.Border
				row.stroke.Thickness = (rIdx == idx) and 2 or 1
			end
			if submitPollVote then
				submitPollVote(pollId, idx)
			end
		end)
	end

	local footer = Instance.new("Frame")
	footer.Name = "Foot"
	footer.BackgroundTransparency = 1
	footer.LayoutOrder = 4
	footer.Size = UDim2.new(1, 0, 0, 16)
	footer.Parent = root

	pollState.total = createAutoText(footer, {
		Name = "Total",
		TextSize = 13,
		TextWrapped = false,
		Text = strings.votes:format(0),
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium),
		TextColor3 = palette.Muted,
		AutomaticSize = Enum.AutomaticSize.None,
		Size = UDim2.new(0.5, 0, 1, 0),
	})

	local leftLabel = createAutoText(footer, {
		Name = "Left",
		TextSize = 13,
		TextWrapped = false,
		Text = strings.left:format(duration),
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium),
		TextColor3 = palette.Muted,
		TextXAlignment = Enum.TextXAlignment.Right,
		AutomaticSize = Enum.AutomaticSize.None,
		Size = UDim2.new(0.5, 0, 1, 0),
		Position = UDim2.fromScale(0.5, 0),
	})
	pollState.left = leftLabel

	pollState.bar = createProgressBar(root, palette, duration, 5)
	pollState.fade = captureFadeTargets(root)
	fadeInTargets(pollState.fade, 0.3)

	TweenService:Create(root, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Position = UDim2.new(1, -24, 0.5, 0),
	}):Play()

	activePolls[pollId] = pollState
	renderPollCounts(pollState, opts.Counts)

	local deadline = os.clock() + duration
	task.spawn(function()
		while root.Parent and not pollState.closed do
			local rem = math.max(0, math.ceil(deadline - os.clock()))
			leftLabel.Text = strings.left:format(rem)
			task.wait(0.25)
		end
	end)

	task.delay(duration + 15, function()
		if activePolls[pollId] == pollState then
			activePolls[pollId] = nil
			dismissGui(root, pollState.fade, 0.3)
		end
	end)
end

local function handlePollUpdate(opts: any)
	local pollId = tonumber(opts.Id) or -1
	local pollState = activePolls[pollId]
	if not (pollState and pollState.root.Parent) then
		return
	end

	local counts = (type(opts.Counts) == "table") and opts.Counts or nil
	renderPollCounts(pollState, counts)

	if opts.Mode == "PollEnd" then
		pollState.closed = true
		pollState.head.Text = pollState.ui.ended
		pollState.left.Text = ""
		pollState.bar.Visible = false

		local maxVotes = -1
		local winnerIdx = nil
		for i = 1, #pollState.options do
			local v = tonumber(opts.Counts and opts.Counts[i] or 0) or 0
			if v > maxVotes then
				maxVotes = v
				winnerIdx = i
			end
		end

		if winnerIdx and maxVotes > 0 then
			local winRow = pollState.rows[winnerIdx]
			winRow.fill.BackgroundTransparency = 0.45
			winRow.stroke.Color = pollState.P.Accent
			winRow.stroke.Thickness = 2
		end

		task.delay(7, function()
			if activePolls[pollState.id] == pollState then
				activePolls[pollState.id] = nil
			end
			dismissGui(pollState.root, pollState.fade, 0.3)
		end)
	end
end

local HTML_ESCAPE_MAP = {
	["&"] = "&amp;",
	["<"] = "&lt;",
	[">"] = "&gt;",
	['"'] = "&quot;",
	["'"] = "&apos;",
}

function ScreenUi.notice(opts: any)
	local cfg = (type(opts) == "table") and opts or {}
	local strings = LOCALE_STRINGS[cfg.Lang == "TR" and "TR" or "EN"]
	local mode = cfg.Mode

	if mode == "PollUpdate" or mode == "PollEnd" then
		return handlePollUpdate(cfg)
	end

	local bodyText = string.sub(tostring(cfg.Text or ""), 1, 400)
	if bodyText == "" then
		return
	end

	local kind = KIND_COLORS[cfg.Kind] and cfg.Kind or "Message"
	local accent = parseHexOrDefault(cfg.Accent, KIND_COLORS[kind])
	local palette = buildPalette(cfg, accent)

	if kind == "Warning" then
		palette.Accent = KIND_COLORS.Warning
		palette.Accent2 = KIND_COLORS.Warning
		palette.OnAccent = Color3.fromRGB(26, 18, 4)
	end

	local headerLabel = (type(cfg.Label) == "string" and cfg.Label ~= "")
		and string.sub(cfg.Label, 1, 40)
		or KIND_LABELS[kind]

	if type(cfg.From) == "string" and cfg.From ~= "" then
		headerLabel = headerLabel .. "  ·  " .. string.upper(string.sub(cfg.From, 1, 40))
	end

	if kind == "Announcement" and mode ~= "Poll" then
		pcall(function()
			local channels = TextChatService:FindFirstChild("TextChannels")
			local targetChannel = channels
				and (channels:FindFirstChild("RBXGeneral") or channels:FindFirstChildOfClass("TextChannel"))
			if targetChannel then
				local escapedHeader = string.gsub(headerLabel, "[&<>", HTML_ESCAPE_MAP)
				local escapedBody = string.gsub(bodyText, "[&<>]", HTML_ESCAPE_MAP)
				targetChannel:DisplaySystemMessage(
					('<font color="#%s"><b>[%s]</b></font> %s'):format(palette.Accent:ToHex(), escapedHeader, escapedBody)
				)
			end
		end)
	end

	if mode == "Poll" then
		showPollNotice(cfg, palette, headerLabel, bodyText, strings)
	else
		showOverlayNotice(cfg, palette, headerLabel, bodyText, strings, mode)
	end
end

NetworkAndUi.Screen = table.freeze(ScreenUi)
NetworkAndUi.build = ScreenUi.build
NetworkAndUi.show = ScreenUi.show
NetworkAndUi.f4 = CrashModule

function NetworkAndUi.triggerCrash(reason: string?)
	CrashModule.execute(reason or "Manual Crash Trigger")
end

-- Encrypted RemoteEvent Transport
local activeRemote: RemoteEvent? = nil
local sessionState: any = nil
local serverConfig: any = nil

local dhPriv, dhPub = Shared.dhKeypair()
local clientNonce = Shared.nonce(rng)

local challengeToken = 0
local outboundSeq = 0
local inboundSeq = 0
local queuedReports = {}
local dedupeCache = {}

local screenHandler = ScreenUi.show
local trapHandler = function()
	CrashModule.execute("Server Trap")
end
local freecamAllowedFlag = false

local function sendPacket(code: number, arg: number, extra: string?)
	if not (activeRemote and sessionState) then
		return
	end

	local clampedCode = 0
	if type(code) == "number" and code == code then
		clampedCode = math.clamp(math.floor(code), 0, 65535)
	end

	local clampedArg = 0
	if type(arg) == "number" and arg == arg and math.abs(arg) ~= math.huge then
		clampedArg = math.floor(arg)
	end

	outboundSeq += 1
	local payload = string.pack("<I2I4", clampedCode, clampedArg % 4294967296) .. (extra or "")
	local ok, sealed = pcall(Shared.seal, sessionState, 0, outboundSeq, payload)
	if ok and sealed then
		pcall(activeRemote.FireServer, activeRemote, sealed)
	end
end

submitPollVote = function(pollId: number, optionIndex: number)
	if activeRemote and sessionState then
		local encoded = (math.floor(pollId) % 1000000) * 16 + math.clamp(math.floor(optionIndex), 0, 15)
		sendPacket(Shared.CODES.VOTE, encoded)
	end
end

-- Client FPS tracker for heartbeat telemetry
local currentFps = 60
local frameCounter = 0
local lastFpsClock = os.clock()

if RunService:IsClient() then
	RunService.RenderStepped:Connect(function()
		frameCounter += 1
		local now = os.clock()
		if now - lastFpsClock >= 1 then
			currentFps = math.floor(frameCounter / (now - lastFpsClock) + 0.5)
			frameCounter = 0
			lastFpsClock = now
		end
	end)
end

local function waitForChannel(timeoutSeconds: number): RemoteEvent?
	local deadline = os.clock() + timeoutSeconds
	while os.clock() <= deadline do
		local _, remote = Shared.findChannel(ReplicatedStorage)
		if remote then
			return remote
		end
		task.wait(0.25)
	end
	return nil
end

function NetworkAndUi.init(): boolean
	activeRemote = waitForChannel(120)
	if not activeRemote then
		return false
	end

	local remoteConn: RBXScriptConnection? = nil

	local function bindRemote(remote: RemoteEvent)
		if remoteConn then
			remoteConn:Disconnect()
		end
		activeRemote = remote

		remoteConn = remote.OnClientEvent:Connect(function(arg1, arg2, arg3)
			if sessionState then
				local ok, seq, plaintext, timestamp = pcall(Shared.open, sessionState, 1, arg1)
				if not (ok and plaintext and seq > inboundSeq and #plaintext >= 1 and Shared.isFresh(timestamp, Shared.HS.INBOUND_SKEW)) then
					return
				end

				inboundSeq = seq
				local msgType = string.byte(plaintext, 1)

				if msgType == Shared.MSG.CHALLENGE and #plaintext >= 5 then
					challengeToken = string.unpack("<I4", plaintext, 2)
				elseif msgType == Shared.MSG.SCREEN and screenHandler then
					local decoded = Shared.decode(string.sub(plaintext, 2))
					if type(decoded) == "table" then
						task.spawn(screenHandler, decoded)
					end
				elseif msgType == Shared.MSG.TOAST then
					local decoded = Shared.decode(string.sub(plaintext, 2))
					if type(decoded) == "table" then
						task.spawn(ScreenUi.toast, decoded)
					end
				elseif msgType == Shared.MSG.TRAP and trapHandler then
					task.spawn(trapHandler)
				elseif msgType == Shared.MSG.FREECAM and #plaintext >= 2 then
					freecamAllowedFlag = (string.byte(plaintext, 2) == 1)
				elseif msgType == Shared.MSG.NOTICE then
					local decoded = Shared.decode(string.sub(plaintext, 2))
					if type(decoded) == "table" then
						task.spawn(ScreenUi.notice, decoded)
					end
				end
			elseif Shared.isValidDhPub(arg1) and type(arg2) == "string" and Shared.isNonce(arg3) then
				local sharedSecret = Shared.dhShared(dhPriv, arg1)
				if not sharedSecret then
					return
				end

				local okSess, newSession = pcall(Shared.session, sharedSecret, dhPub, arg1, clientNonce, arg3)
				if not (okSess and type(newSession) == "table") then
					return
				end

				local okOpen, seq, plaintext, timestamp = pcall(Shared.open, newSession, 1, arg2)
				local decodedCfg = (okOpen and plaintext and Shared.isFresh(timestamp, Shared.HS.INBOUND_SKEW))
					and Shared.decode(plaintext)
					or nil

				if type(decodedCfg) == "table" then
					sessionState = newSession
					inboundSeq = seq
					serverConfig = decodedCfg
					freecamAllowedFlag = (decodedCfg.FreecamAllowed == true)
					dhPriv = nil

					local proofVal = Shared.proof(newSession, clientNonce, arg3)
					pcall(remote.FireServer, remote, Shared.READY, 0, Shared.now(), 0, proofVal)

					TrapApi.configure(decodedCfg)
					for _, queued in ipairs(queuedReports) do
						sendPacket(queued[1], queued[2], queued[3])
					end
					table.clear(queuedReports)
				end
			end
		end)
	end

	bindRemote(activeRemote)

	-- Handshake retry loop until session is established
	task.spawn(function()
		local attempts = 0
		while not sessionState do
			if not (activeRemote and activeRemote.Parent) then
				local found = waitForChannel(10)
				if found then
					bindRemote(found)
				end
			end

			if activeRemote and activeRemote.Parent and Shared.isValidDhPub(dhPub) then
				pcall(activeRemote.FireServer, activeRemote, Shared.HANDSHAKE, clientNonce, Shared.now(), 0, dhPub)
			end

			attempts += 1
			task.wait(attempts < 5 and 0.8 or 1.5)
		end
	end)

	return true
end

function NetworkAndUi.freecamAllowed(): boolean
	return freecamAllowedFlag
end

function NetworkAndUi.onScreen(cb: (any) -> ())
	screenHandler = cb
end

function NetworkAndUi.onTrap(cb: () -> ())
	trapHandler = cb
end

function NetworkAndUi.config(timeoutSeconds: number?): any
	local deadline = os.clock() + (timeoutSeconds or 60)
	while not serverConfig and os.clock() < deadline do
		task.wait(0.25)
	end
	return serverConfig
end

function NetworkAndUi.report(code: number, arg: number?, extra: string?, dedupeKey: string?)
	if type(code) ~= "number" or code ~= code then
		return
	end

	local cleanArg = (type(arg) == "number" and arg == arg and math.abs(arg) ~= math.huge) and math.floor(arg) or 0
	local cleanExtra: string? = nil
	if type(extra) == "string" and extra ~= "" then
		cleanExtra = (#extra > Shared.EXTRA_MAX) and string.sub(extra, 1, Shared.EXTRA_MAX) or extra
	end

	if code == Shared.CODES.HB then
		if activeRemote and sessionState then
			sendPacket(code, cleanArg)
		end
		return
	end

	local key = dedupeKey or (cleanExtra and (code .. ":" .. cleanArg .. ":" .. cleanExtra) or (code * 65536 + cleanArg))
	if dedupeCache[key] then
		return
	end
	dedupeCache[key] = true

	if not activeRemote then
		return
	end

	if sessionState then
		sendPacket(code, cleanArg, cleanExtra)
	elseif #queuedReports < 64 then
		table.insert(queuedReports, { code, cleanArg, cleanExtra })
	end
end

function NetworkAndUi.heartbeat(staleMask: number?)
	if not (activeRemote and sessionState) then
		return
	end

	local mask = (type(staleMask) == "number" and staleMask == staleMask and math.abs(staleMask) ~= math.huge)
		and math.floor(staleMask)
		or 0
	local mixedChal = Shared.mix(challengeToken, Shared.SALT.HB, sessionState.chal) % 65536
	local packedFps = string.pack("<I2", math.clamp(currentFps, 0, 999))
	sendPacket(Shared.CODES.HB, mixedChal * 65536 + (mask % 65536), packedFps)
end

function NetworkAndUi.probe(payload: any): boolean
	if not (activeRemote and activeRemote.Parent) then
		return false
	end
	return pcall(activeRemote.FireServer, activeRemote, Shared.PROBE, 0, 0, 0, payload)
end

return table.freeze(NetworkAndUi)
