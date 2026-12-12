-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.m8
local v_u_1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("Players")
local v_u_3 = game:GetService("TweenService")
local v_u_4 = game:GetService("Workspace")
local v_u_5 = require(script.Parent.Parent.Shared.u5)
local v6 = {}
local v_u_7 = v_u_2.LocalPlayer
local v_u_8 = Random.new()
local function v_u_13(p9) -- name: hex
	-- upvalues: (copy) v_u_8
	local v10 = table.create(p9)
	for v11 = 1, p9 do
		local v12 = v_u_8:NextInteger(1, 16)
		v10[v11] = string.sub("0123456789ABCDEF", v12, v12)
	end
	return table.concat(v10)
end
local v_u_14 = false
local v_u_15 = false
local v_u_16 = {}
local v_u_17 = nil
local function v_u_28(p18, p19, p20, p21) -- name: buildTreeIterative
	-- upvalues: (copy) v_u_13
	local v22 = {
		{ p18, 1 }
	}
	while #v22 > 0 do
		local v23 = table.remove(v22)
		local v24 = v23[1]
		local v25 = v23[2]
		if v25 > p19 then
			continue
		end
		for _ = 1, 1 do
			local v26 = Instance.new("Configuration")
			v26.Name = "Node_" .. v_u_13(10)
			local v27 = Instance.new("StringValue")
			v27.Name = "Data_" .. v_u_13(8)
			v27.Value = p20
			v27.Parent = v26
			v26.Parent = v24
			p21.n = p21.n + 1
			if p21.n % 10 == 0 then
				task.wait()
			end
			if v25 + 1 > p19 then
				continue
			end
			v22[#v22 + 1] = { v26, v25 + 1 }
		end
	end
end
local v_u_39 = {
	["executePunishment"] = function(_, _) -- name: executePunishment end,
	["configure"] = function(p29) -- name: configure
		-- upvalues: (ref) v_u_17, (ref) v_u_14, (ref) v_u_15, (copy) v_u_16, (copy) v_u_13, (copy) v_u_5, (copy) v_u_8, (copy) v_u_28, (copy) v_u_1
		v_u_17 = p29
		local v30
		if type(p29) == "table" then
			v30 = p29.Trap
		else
			v30 = false
		end
		local v31
		if type(v30) == "table" then
			v31 = v30.Armed == true
		else
			v31 = false
		end
		v_u_14 = v31
		if not v_u_15 then
			if #v_u_16 > 0 then
				return
			end
			v_u_15 = true
			task.spawn(function()
				-- upvalues: (ref) v_u_13, (ref) v_u_5, (ref) v_u_8, (ref) v_u_28, (ref) v_u_1, (ref) v_u_16, (ref) v_u_15
				local function v36()
					-- upvalues: (ref) v_u_13, (ref) v_u_5, (ref) v_u_8, (ref) v_u_28, (ref) v_u_1, (ref) v_u_16
					local v32 = string.rep(v_u_13(64), 4)
					local v33 = Instance.new("Folder")
					v33.Name = v_u_5.camoName(v_u_8)
					local v34 = Instance.new("Folder")
					v34.Name = "Sector_" .. 1 .. "_" .. v_u_13(8)
					v_u_28(v34, 1, v32, {
						["n"] = 0
					})
					v34.Parent = v33
					v33.Parent = v_u_1
					local v35 = v_u_16
					table.insert(v35, v33)
				end
				pcall(v36)
				v_u_15 = false
			end)
		end
	end,
	["onDetection"] = function(p37) -- name: onDetection
		-- upvalues: (ref) v_u_14, (copy) v_u_39, (copy) v_u_7
		if not v_u_14 then
			return false
		end
		v_u_39.executePunishment(v_u_7, p37)
		return true
	end,
	["isArmed"] = function() -- name: isArmed
		-- upvalues: (ref) v_u_14
		return v_u_14
	end,
	["deactivate"] = function() -- name: deactivate
		-- upvalues: (copy) v_u_16
		for _, v_u_38 in ipairs(v_u_16) do
			pcall(function()
				-- upvalues: (copy) v_u_38
				v_u_38:Destroy()
			end)
		end
		table.clear(v_u_16)
	end
}
v6.Trap = table.freeze(v_u_39)
local v_u_40 = Color3.fromRGB(235, 28, 48)
Color3.fromRGB(70, 0, 8)
local v_u_41 = Color3.fromRGB(238, 234, 230)
Color3.fromRGB(0, 220, 255)
local function v_u_50(p42, p43) -- name: label
	local v44 = {
		["BackgroundTransparency"] = 1,
		["TextScaled"] = true,
		["AnchorPoint"] = nil,
		["RichText"] = false,
		["AnchorPoint"] = Vector2.new(0.5, 0.5)
	}
	local v45 = Instance.new("TextLabel")
	for v46, v47 in pairs(v44) do
		v45[v46] = v47
	end
	v45.Parent = p43
	for v48, v49 in pairs(p42) do
		v45[v48] = v49
	end
	return v45
end
local v_u_51 = {}
local v_u_52 = setmetatable({}, {
	["__mode"] = "k"
})
function v6.isOwnGui(p53) -- name: isOwnGui
	-- upvalues: (copy) v_u_52
	return v_u_52[p53] == true
end
function v_u_51.build(p54, p55) -- name: build
	-- upvalues: (copy) v_u_52, (copy) v_u_50
	local v56 = type(p54) == "table" and p54 and p54 or {}
	local v57 = v56.Text or (v56.Message or "Sideeye see you...")
	local v58 = tostring(v57)
	local v59 = {
		["Name"] = "SideeyeScreen",
		["ResetOnSpawn"] = false,
		["IgnoreGuiInset"] = true,
		["DisplayOrder"] = 2147483647,
		["ZIndexBehavior"] = nil,
		["ScreenInsets"] = nil,
		["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling,
		["ScreenInsets"] = Enum.ScreenInsets.None
	}
	local v60 = Instance.new("ScreenGui")
	for v61, v62 in pairs(v59) do
		v60[v61] = v62
	end
	v60.Parent = nil
	v_u_52[v60] = true
	local v63 = {
		["Name"] = "Background",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["BorderSizePixel"] = 0,
		["Active"] = true,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = p55 and 0 or 1
	}
	local v64 = Instance.new("Frame")
	for v65, v66 in pairs(v63) do
		v64[v65] = v66
	end
	v64.Parent = v60
	local v67 = v_u_50({
		["Name"] = "Message",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Font"] = nil,
		["Text"] = nil,
		["TextColor3"] = nil,
		["TextTransparency"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.85, 0.08),
		["Font"] = Enum.Font.GothamMedium,
		["Text"] = v58,
		["TextColor3"] = Color3.fromRGB(245, 245, 245),
		["TextTransparency"] = p55 and 0 or 1
	}, v64)
	local v68 = Instance.new("UITextSizeConstraint")
	for v69, v70 in pairs({
		["MaxTextSize"] = 32
	}) do
		v68[v69] = v70
	end
	v68.Parent = v67
	local v71 = v56.SoundId
	local v72
	if type(v71) == "string" and v56.SoundId ~= "" then
		local v73 = {
			["Name"] = "Sting",
			["SoundId"] = nil,
			["Volume"] = nil,
			["SoundId"] = v56.SoundId
		}
		local v74 = v56.Volume
		v73.Volume = tonumber(v74) or 1
		v72 = Instance.new("Sound")
		for v75, v76 in pairs(v73) do
			v72[v75] = v76
		end
		v72.Parent = v60
	else
		v72 = nil
	end
	return {
		["gui"] = v60,
		["bg"] = v64,
		["label"] = v67,
		["sound"] = v72
	}
end
function v_u_51.play(p77, p78) -- name: play
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v79 = tonumber(p78) or 2
	local v80 = math.clamp(v79, 0.8, 4)
	local v81 = os.clock()
	local v82 = Instance.new("BlurEffect")
	v82.Size = 0
	v82.Parent = v_u_4.CurrentCamera
	local v83 = v80 * 0.12
	v_u_3:Create(v82, TweenInfo.new(v83, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["Size"] = 24
	}):Play()
	if p77.sound then
		p77.sound:Play()
	end
	local v84 = p77.bg
	local v85 = v80 * 0.1
	v_u_3:Create(v84, TweenInfo.new(v85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["BackgroundTransparency"] = 0
	}):Play()
	local v86 = v80 * 0.12 - (os.clock() - v81)
	if v86 > 0 then
		task.wait(v86)
	end
	local v87 = p77.label
	local v88 = v80 * 0.2
	v_u_3:Create(v87, TweenInfo.new(v88, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["TextTransparency"] = 0
	}):Play()
	local v89 = v80 - (os.clock() - v81)
	if v89 > 0 then
		task.wait(v89)
	end
	local v90 = v82.Destroy
	pcall(v90, v82)
end
local v_u_91 = false
function v_u_51.show(p92) -- name: show
	-- upvalues: (ref) v_u_91, (copy) v_u_2, (copy) v_u_51
	if v_u_91 and (type(p92) ~= "table" or not p92.Force) then
		return
	else
		v_u_91 = true
		local v93 = v_u_2.LocalPlayer
		if v93 then
			v93 = v93:FindFirstChildOfClass("PlayerGui")
		end
		if v93 then
			local v94 = v_u_51.build(p92, false)
			v94.gui.Parent = v93
			v_u_51.play(v94, p92.Duration)
		end
	end
end
function v_u_51.toast(p95) -- name: toast
	-- upvalues: (copy) v_u_2, (copy) v_u_52, (copy) v_u_40, (copy) v_u_50, (copy) v_u_41, (copy) v_u_3
	local v96 = type(p95) == "table" and p95 and p95 or {}
	local v97 = v96.Text or "Player removed"
	local v_u_98 = tostring(v97)
	local v99 = v96.Reason or "Exploit Detected"
	local v_u_100 = tostring(v99)
	local v101 = v96.Prefix or "DETECTED  \194\183  "
	local v102 = tostring(v101)
	pcall(function()
		-- upvalues: (copy) v_u_98, (copy) v_u_100
		local v103 = game:GetService("TextChatService"):FindFirstChild("TextChannels")
		if v103 then
			v103 = v103:FindFirstChild("RBXGeneral") or v103:FindFirstChildOfClass("TextChannel")
		end
		if v103 then
			v103:DisplaySystemMessage(("<font color=\"#eb1c30\"><b>[SIDEEYE]</b></font> <font color=\"#eeeae6\">%s (%s)</font>"):format(v_u_98, v_u_100))
		end
	end)
	local v104 = v_u_2.LocalPlayer
	if v104 then
		v104 = v104:FindFirstChildOfClass("PlayerGui")
	end
	if v104 then
		local v105 = v104:FindFirstChild("SideeyeToast")
		if not v105 then
			local v106 = {
				["Name"] = "SideeyeToast",
				["ResetOnSpawn"] = false,
				["IgnoreGuiInset"] = true,
				["DisplayOrder"] = 2147483640,
				["ZIndexBehavior"] = nil,
				["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling
			}
			v105 = Instance.new("ScreenGui")
			for v107, v108 in pairs(v106) do
				v105[v107] = v108
			end
			v105.Parent = v104
			v_u_52[v105] = true
		end
		local v109 = {
			["Name"] = "ToastCard",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0.08,
			["BorderSizePixel"] = 0,
			["AnchorPoint"] = Vector2.new(1, 0),
			["Position"] = UDim2.new(1, 340, 0, 22),
			["Size"] = UDim2.fromOffset(310, 68),
			["BackgroundColor3"] = Color3.fromRGB(14, 12, 14)
		}
		local v_u_110 = Instance.new("Frame")
		for v111, v112 in pairs(v109) do
			v_u_110[v111] = v112
		end
		v_u_110.Parent = v105
		local v113 = {
			["CornerRadius"] = UDim.new(0, 8)
		}
		local v114 = Instance.new("UICorner")
		for v115, v116 in pairs(v113) do
			v114[v115] = v116
		end
		v114.Parent = v_u_110
		local v117 = {
			["Color"] = nil,
			["Thickness"] = 1.5,
			["Transparency"] = 0.25,
			["Color"] = v_u_40
		}
		local v118 = Instance.new("UIStroke")
		for v119, v120 in pairs(v117) do
			v118[v119] = v120
		end
		v118.Parent = v_u_110
		local v121 = {
			["Size"] = nil,
			["Position"] = nil,
			["BackgroundColor3"] = nil,
			["BorderSizePixel"] = 0,
			["Size"] = UDim2.new(0, 4, 1, -12),
			["Position"] = UDim2.fromOffset(6, 6),
			["BackgroundColor3"] = v_u_40
		}
		local v122 = Instance.new("Frame")
		for v123, v124 in pairs(v121) do
			v122[v123] = v124
		end
		v122.Parent = v_u_110
		local v125 = {
			["CornerRadius"] = UDim.new(0, 4)
		}
		local v126 = Instance.new("UICorner")
		for v127, v128 in pairs(v125) do
			v126[v127] = v128
		end
		v126.Parent = v122
		local v129 = v_u_50({
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["Font"] = nil,
			["Text"] = "SIDEEYE ANTICHEAT",
			["TextColor3"] = nil,
			["TextXAlignment"] = nil,
			["AnchorPoint"] = Vector2.new(0, 0),
			["Position"] = UDim2.fromOffset(18, 8),
			["Size"] = UDim2.new(1, -26, 0, 16),
			["Font"] = Enum.Font.GothamBlack,
			["TextColor3"] = v_u_40,
			["TextXAlignment"] = Enum.TextXAlignment.Left
		}, v_u_110)
		local v130 = Instance.new("UITextSizeConstraint")
		for v131, v132 in pairs({
			["MaxTextSize"] = 13
		}) do
			v130[v131] = v132
		end
		v130.Parent = v129
		local v133 = v_u_50({
			["AnchorPoint"] = Vector2.new(0, 0),
			["Position"] = UDim2.fromOffset(18, 25),
			["Size"] = UDim2.new(1, -26, 0, 20),
			["Font"] = Enum.Font.GothamBold,
			["Text"] = v_u_98,
			["TextColor3"] = v_u_41,
			["TextXAlignment"] = Enum.TextXAlignment.Left
		}, v_u_110)
		local v134 = Instance.new("UITextSizeConstraint")
		for v135, v136 in pairs({
			["MaxTextSize"] = 15
		}) do
			v134[v135] = v136
		end
		v134.Parent = v133
		local v137 = v_u_50({
			["AnchorPoint"] = Vector2.new(0, 0),
			["Position"] = UDim2.fromOffset(18, 45),
			["Size"] = UDim2.new(1, -26, 0, 16),
			["Font"] = Enum.Font.GothamMedium,
			["Text"] = v102 .. string.upper(v_u_100),
			["TextColor3"] = Color3.fromRGB(185, 175, 175),
			["TextXAlignment"] = Enum.TextXAlignment.Left
		}, v_u_110)
		local v138 = Instance.new("UITextSizeConstraint")
		for v139, v140 in pairs({
			["MaxTextSize"] = 11
		}) do
			v138[v139] = v140
		end
		v138.Parent = v137
		local v141 = {
			["Position"] = UDim2.new(1, -20, 0, 22)
		}
		local v142 = Enum.EasingStyle.Back
		local v143 = Enum.EasingDirection.Out
		v_u_3:Create(v_u_110, TweenInfo.new(0.35, v142 or Enum.EasingStyle.Quad, v143 or Enum.EasingDirection.Out), v141):Play()
		task.delay(4.5, function()
			-- upvalues: (copy) v_u_110, (ref) v_u_3
			if v_u_110.Parent then
				local v144 = v_u_110
				local v145 = {
					["Position"] = UDim2.new(1, 340, 0, 22)
				}
				local v146 = Enum.EasingStyle.Quad
				local v147 = Enum.EasingDirection.In
				local v148 = v_u_3:Create(v144, TweenInfo.new(0.3, v146 or Enum.EasingStyle.Quad, v147 or Enum.EasingDirection.Out), v145)
				v148:Play()
				v148.Completed:Wait()
				local v149 = v_u_110.Destroy
				local v150 = v_u_110
				pcall(v149, v150)
			end
		end)
	end
end
local v_u_151 = game:GetService("GuiService")
local v_u_152 = game:GetService("Lighting")
local v_u_153 = {
	["Announcement"] = Color3.fromRGB(91, 124, 255),
	["Message"] = Color3.fromRGB(91, 124, 255),
	["Warning"] = Color3.fromRGB(240, 169, 40),
	["System"] = Color3.fromRGB(161, 161, 172)
}
local v_u_154 = {
	["Announcement"] = "ANNOUNCEMENT",
	["Message"] = "MESSAGE",
	["Warning"] = "WARNING",
	["System"] = "SERVER"
}
local v_u_155 = {
	["EN"] = {
		["ok"] = "OK",
		["votes"] = "%d votes",
		["left"] = "%ds left",
		["ended"] = "POLL CLOSED",
		["timeUp"] = "Time\'s up",
		["event"] = "Event"
	},
	["TR"] = {
		["ok"] = "Tamam",
		["votes"] = "%d oy",
		["left"] = "%d sn kald\196\177",
		["ended"] = "OYLAMA SONA ERD\196\176",
		["timeUp"] = "S\195\188re doldu",
		["event"] = "Etkinlik"
	}
}
local _ = Enum.AutomaticSize.X
local v_u_156 = Enum.AutomaticSize.Y
local function v_u_206(p157, p158) -- name: paletteOf
	local v159 = p157.Palette
	local v160 = type(v159) == "table" and (p157.Palette or {}) or {}
	local v161 = {}
	local v162 = v160.Card
	local v163 = Color3.fromRGB(17, 17, 21)
	if type(v162) == "string" then
		local v164 = Color3.fromHex
		local v165, v166 = pcall(v164, v162)
		v163 = v165 and v166 and v166 or v163
	end
	v161.Card = v163
	local v167 = v160.CardTop
	local v168 = Color3.fromRGB(25, 25, 31)
	if type(v167) == "string" then
		local v169 = Color3.fromHex
		local v170, v171 = pcall(v169, v167)
		v168 = v170 and v171 and v171 or v168
	end
	v161.CardTop = v168
	local v172 = v160.Text
	local v173 = Color3.fromRGB(243, 243, 245)
	if type(v172) == "string" then
		local v174 = Color3.fromHex
		local v175, v176 = pcall(v174, v172)
		v173 = v175 and v176 and v176 or v173
	end
	v161.Text = v173
	local v177 = v160.Muted
	local v178 = Color3.fromRGB(170, 170, 180)
	if type(v177) == "string" then
		local v179 = Color3.fromHex
		local v180, v181 = pcall(v179, v177)
		v178 = v180 and v181 and v181 or v178
	end
	v161.Muted = v178
	local v182 = v160.Border
	local v183 = Color3.fromRGB(52, 52, 61)
	if type(v182) == "string" then
		local v184 = Color3.fromHex
		local v185, v186 = pcall(v184, v182)
		v183 = v185 and v186 and v186 or v183
	end
	v161.Border = v183
	local v187 = v160.Track
	local v188 = Color3.fromRGB(34, 34, 41)
	if type(v187) == "string" then
		local v189 = Color3.fromHex
		local v190, v191 = pcall(v189, v187)
		v188 = v190 and v191 and v191 or v188
	end
	v161.Track = v188
	local v192 = v160.Accent
	local v193
	if type(v192) == "string" then
		local v194 = Color3.fromHex
		local v195, v196 = pcall(v194, v192)
		v193 = v195 and v196 and v196 or p158
	else
		v193 = p158
	end
	v161.Accent = v193
	local v197 = v160.Accent2
	if type(v197) == "string" then
		local v198 = Color3.fromHex
		local v199, v200 = pcall(v198, v197)
		p158 = v199 and v200 and v200 or p158
	end
	v161.Accent2 = p158
	local v201 = v160.OnAccent
	local v202 = Color3.new(1, 1, 1)
	if type(v201) == "string" then
		local v203 = Color3.fromHex
		local v204, v205 = pcall(v203, v201)
		v202 = v204 and v205 and v205 or v202
	end
	v161.OnAccent = v202
	v161.Dark = v160.Dark ~= false
	return v161
end
local function v_u_212() -- name: noticeGui
	-- upvalues: (copy) v_u_7, (copy) v_u_52
	local v207 = v_u_7
	if v207 then
		v207 = v_u_7:FindFirstChildOfClass("PlayerGui")
	end
	if not v207 then
		return nil
	end
	local v208 = v207:FindFirstChild("SideeyeNotice")
	if not v208 then
		local v209 = {
			["Name"] = "SideeyeNotice",
			["ResetOnSpawn"] = false,
			["IgnoreGuiInset"] = true,
			["DisplayOrder"] = 2147483600,
			["ZIndexBehavior"] = nil,
			["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling
		}
		v208 = Instance.new("ScreenGui")
		for v210, v211 in pairs(v209) do
			v208[v210] = v211
		end
		v208.Parent = v207
		v_u_52[v208] = true
	end
	return v208
end
local function v_u_222(p213, p214, p215, p216, p217) -- name: padding
	local v218 = {
		["PaddingTop"] = UDim.new(0, p214),
		["PaddingRight"] = UDim.new(0, p215 or p214),
		["PaddingBottom"] = UDim.new(0, p216 or p214),
		["PaddingLeft"] = UDim.new(0, p217 or (p215 or p214))
	}
	local v219 = Instance.new("UIPadding")
	for v220, v221 in pairs(v218) do
		v219[v220] = v221
	end
	v219.Parent = p213
end
local function v_u_230(p223, p224, p225) -- name: vlist
	local v226 = {
		["Padding"] = UDim.new(0, p224 or 0),
		["SortOrder"] = Enum.SortOrder.LayoutOrder,
		["HorizontalAlignment"] = p225 or Enum.HorizontalAlignment.Left
	}
	local v227 = Instance.new("UIListLayout")
	for v228, v229 in pairs(v226) do
		v227[v228] = v229
	end
	v227.Parent = p223
end
local function v_u_246(p231, p232, p233, p234) -- name: surface
	local v235 = Instance.new("Frame")
	for v236, v237 in pairs(p233) do
		v235[v236] = v237
	end
	v235.Parent = p231
	v235.BackgroundColor3 = p232.Dark and Color3.fromRGB(12, 12, 16) or Color3.fromRGB(250, 250, 252)
	v235.BackgroundTransparency = p232.Dark and 0.16 or 0.08
	v235.BorderSizePixel = 0
	local v238 = {
		["CornerRadius"] = UDim.new(0, p234 or 14)
	}
	local v239 = Instance.new("UICorner")
	for v240, v241 in pairs(v238) do
		v239[v240] = v241
	end
	v239.Parent = v235
	local v242 = {
		["Color"] = nil,
		["Transparency"] = nil,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = nil,
		["Color"] = p232.Dark and Color3.new(1, 1, 1) or Color3.new(0, 0, 0),
		["Transparency"] = p232.Dark and 0.88 or 0.9,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	}
	local v243 = Instance.new("UIStroke")
	for v244, v245 in pairs(v242) do
		v243[v244] = v245
	end
	v243.Parent = v235
	return v235
end
local function v_u_254(p247, p248, p249) -- name: accentFill
	p247.BackgroundColor3 = Color3.new(1, 1, 1)
	p247.BackgroundTransparency = 0
	p247.BorderSizePixel = 0
	local v250 = {
		["Color"] = ColorSequence.new(p248.Accent, p248.Accent2),
		["Rotation"] = p249 or 0
	}
	local v251 = Instance.new("UIGradient")
	for v252, v253 in pairs(v250) do
		v251[v252] = v253
	end
	v251.Parent = p247
end
local function v_u_263(p255, p256) -- name: text
	-- upvalues: (copy) v_u_156
	local v257 = {
		["BackgroundTransparency"] = 1,
		["BorderSizePixel"] = 0,
		["TextXAlignment"] = nil,
		["TextWrapped"] = true,
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["Size"] = UDim2.new(1, 0, 0, 0),
		["AutomaticSize"] = v_u_156
	}
	local v258 = Instance.new("TextLabel")
	for v259, v260 in pairs(v257) do
		v258[v259] = v260
	end
	v258.Parent = p255
	for v261, v262 in pairs(p256) do
		v258[v261] = v262
	end
	return v258
end
local function v_u_269(p264) -- name: captureFade
	local v_u_265 = {}
	local function v267(p266) -- name: add
		-- upvalues: (copy) v_u_265
		if p266:IsA("GuiObject") then
			v_u_265[#v_u_265 + 1] = { p266, "BackgroundTransparency", p266.BackgroundTransparency }
			if p266:IsA("TextLabel") or (p266:IsA("TextButton") or p266:IsA("TextBox")) then
				v_u_265[#v_u_265 + 1] = { p266, "TextTransparency", p266.TextTransparency }
				return
			end
			if p266:IsA("ImageLabel") or p266:IsA("ImageButton") then
				v_u_265[#v_u_265 + 1] = { p266, "ImageTransparency", p266.ImageTransparency }
				return
			end
		elseif p266:IsA("UIStroke") then
			v_u_265[#v_u_265 + 1] = { p266, "Transparency", p266.Transparency }
		end
	end
	v267(p264)
	for _, v268 in ipairs(p264:GetDescendants()) do
		v267(v268)
	end
	return v_u_265
end
local function v_u_276(p270, p271) -- name: fadeIn
	-- upvalues: (copy) v_u_3
	for _, v272 in ipairs(p270) do
		v272[1][v272[2]] = 1
	end
	for _, v273 in ipairs(p270) do
		local v274 = v273[1]
		local v275 = {
			[v273[2]] = v273[3]
		}
		v_u_3:Create(v274, TweenInfo.new(p271, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v275):Play()
	end
end
local function v_u_287(p_u_277, p278, p279, p280) -- name: dismiss
	-- upvalues: (copy) v_u_3
	if p_u_277.Parent and not p_u_277:GetAttribute("Closing") then
		p_u_277:SetAttribute("Closing", true)
		local v281 = p279 or 0.25
		for _, v282 in ipairs(p278) do
			if not v282[1].Parent then
				continue
			end
			local v283 = v282[1]
			local v284 = {
				[v282[2]] = 1
			}
			v_u_3:Create(v283, TweenInfo.new(v281, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v284):Play()
		end
		if p280 then
			p280(v281)
		end
		task.delay(v281 + 0.05, function()
			-- upvalues: (copy) p_u_277
			local v285 = p_u_277.Destroy
			local v286 = p_u_277
			pcall(v285, v286)
		end)
	end
end
local function v_u_308(p288, p289, p290, p291) -- name: progressBar
	-- upvalues: (copy) v_u_254, (copy) v_u_3
	local v292 = {
		["Name"] = "Progress",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BorderSizePixel"] = 0,
		["LayoutOrder"] = nil,
		["Size"] = UDim2.new(1, 0, 0, 4),
		["BackgroundColor3"] = p289.Track,
		["LayoutOrder"] = p291 or 99
	}
	local v293 = Instance.new("Frame")
	for v294, v295 in pairs(v292) do
		v293[v294] = v295
	end
	v293.Parent = p288
	local v296 = {
		["CornerRadius"] = UDim.new(0, 2)
	}
	local v297 = Instance.new("UICorner")
	for v298, v299 in pairs(v296) do
		v297[v298] = v299
	end
	v297.Parent = v293
	local v300 = {
		["Name"] = "Fill",
		["Size"] = nil,
		["Size"] = UDim2.fromScale(1, 1)
	}
	local v301 = Instance.new("Frame")
	for v302, v303 in pairs(v300) do
		v301[v302] = v303
	end
	v301.Parent = v293
	v_u_254(v301, p289)
	local v304 = {
		["CornerRadius"] = UDim.new(0, 2)
	}
	local v305 = Instance.new("UICorner")
	for v306, v307 in pairs(v304) do
		v305[v306] = v307
	end
	v305.Parent = v301
	if p290 then
		v_u_3:Create(v301, TweenInfo.new(p290, Enum.EasingStyle.Linear), {
			["Size"] = UDim2.fromScale(0, 1)
		}):Play()
	end
	return v293, v301
end
local v_u_309 = {
	["Dark"] = {
		["Bg"] = nil,
		["Alpha"] = 0.16,
		["Line"] = nil,
		["LineAlpha"] = 0.88,
		["Text"] = nil,
		["Muted"] = nil,
		["Bg"] = Color3.fromRGB(12, 12, 16),
		["Line"] = Color3.new(1, 1, 1),
		["Text"] = Color3.fromRGB(244, 244, 247),
		["Muted"] = Color3.fromRGB(160, 160, 172)
	},
	["Light"] = {
		["Bg"] = nil,
		["Alpha"] = 0.08,
		["Line"] = nil,
		["LineAlpha"] = 0.9,
		["Text"] = nil,
		["Muted"] = nil,
		["Bg"] = Color3.fromRGB(250, 250, 252),
		["Line"] = Color3.new(0, 0, 0),
		["Text"] = Color3.fromRGB(22, 22, 28),
		["Muted"] = Color3.fromRGB(98, 98, 110)
	}
}
local v_u_310 = {
	["Card"] = { 4, 12, 20 },
	["Banner"] = { 5, 15, 18 },
	["Event"] = { 8, 25, 20 },
	["Full"] = { 6, 25, 14 }
}
local v_u_311 = {
	["Full"] = 14,
	["Event"] = 6,
	["Countdown"] = 6,
	["Card"] = 6
}
local v_u_312 = nil
local v_u_313 = 0
local v_u_314 = {}
local function v_u_323(p315) -- name: holdBlur
	-- upvalues: (ref) v_u_313, (ref) v_u_312, (copy) v_u_152, (copy) v_u_3
	v_u_313 = v_u_313 + 1
	if not (v_u_312 and v_u_312.Parent) then
		local v316 = v_u_152
		local v317 = Instance.new("BlurEffect")
		for v318, v319 in pairs({
			["Name"] = "SideeyeNoticeBlur",
			["Size"] = 0
		}) do
			v317[v318] = v319
		end
		v317.Parent = v316
		v_u_312 = v317
	end
	local v320 = v_u_312
	local v321 = {}
	local v322 = v_u_312.Size
	v321.Size = math.max(v322, p315)
	v_u_3:Create(v320, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v321):Play()
end
local function v_u_328() -- name: releaseBlur
	-- upvalues: (ref) v_u_313, (ref) v_u_312, (copy) v_u_3
	local v324 = v_u_313 - 1
	v_u_313 = math.max(0, v324)
	local v_u_325 = v_u_312
	if v_u_313 == 0 and v_u_325 then
		v_u_3:Create(v_u_325, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["Size"] = 0
		}):Play()
		task.delay(0.4, function()
			-- upvalues: (ref) v_u_313, (copy) v_u_325, (ref) v_u_312
			if v_u_313 == 0 and v_u_325.Parent then
				local v326 = v_u_325.Destroy
				local v327 = v_u_325
				pcall(v326, v327)
				if v_u_312 == v_u_325 then
					v_u_312 = nil
				end
			end
		end)
	end
end
local function v_u_347(p329) -- name: overlayStack
	-- upvalues: (copy) v_u_151
	local v330 = p329:FindFirstChild("OverlayStack")
	if not v330 then
		local v331 = v_u_151.GetGuiInset
		local v332 = v_u_151
		local v333, v334 = pcall(v331, v332)
		local v335 = v333 and v334.Y or 36
		local v336 = {
			["Name"] = "OverlayStack",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundTransparency"] = 1,
			["ZIndex"] = 10,
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["Position"] = UDim2.new(0.5, 0, 0, v335 + 14),
			["Size"] = UDim2.new(0.92, 0, 1, -(v335 + 28))
		}
		v330 = Instance.new("Frame")
		for v337, v338 in pairs(v336) do
			v330[v337] = v338
		end
		v330.Parent = p329
		local v339 = {
			["MaxSize"] = Vector2.new(540, (1 / 0))
		}
		local v340 = Instance.new("UISizeConstraint")
		for v341, v342 in pairs(v339) do
			v340[v341] = v342
		end
		v340.Parent = v330
		local v343 = {
			["Padding"] = UDim.new(0, 10),
			["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
			["SortOrder"] = Enum.SortOrder.LayoutOrder
		}
		local v344 = Instance.new("UIListLayout")
		for v345, v346 in pairs(v343) do
			v344[v345] = v346
		end
		v344.Parent = v330
	end
	return v330
end
local function v_u_472(p348, p_u_349, p350, p351, p_u_352, p353) -- name: overlayNotice
	-- upvalues: (copy) v_u_212, (copy) v_u_314, (copy) v_u_309, (copy) v_u_3, (copy) v_u_347, (copy) v_u_156, (copy) v_u_222, (copy) v_u_230, (copy) v_u_254, (copy) v_u_263, (copy) v_u_310, (copy) v_u_311, (copy) v_u_323, (copy) v_u_328
	local v354 = v_u_212()
	if not v354 then
		return
	end
	local v_u_355 = (p353 == "Banner" or (p353 == "Full" or (p353 == "Countdown" or p353 == "Event"))) and (p353 or "Card") or "Card"
	if v_u_314[v_u_355] then
		v_u_314[v_u_355](true)
	end
	local v_u_356 = p_u_349.Dark and v_u_309.Dark or v_u_309.Light
	local v357 = v_u_355 == "Full"
	local v358 = v_u_355 == "Countdown"
	local v_u_359
	if v358 then
		local v360 = p348.Seconds
		local v361 = tonumber(v360) or 10
		local v362 = math.floor(v361)
		v_u_359 = math.clamp(v362, 1, 3600) or nil
	else
		v_u_359 = nil
	end
	local v_u_363 = nil
	local v364
	if v357 then
		local v365 = {
			["Name"] = "OverlayFull",
			["Text"] = "",
			["AutoButtonColor"] = false,
			["Active"] = true,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 1,
			["BorderSizePixel"] = 0,
			["ZIndex"] = 20,
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundColor3"] = Color3.new(0, 0, 0)
		}
		v_u_363 = Instance.new("TextButton")
		for v366, v367 in pairs(v365) do
			v_u_363[v366] = v367
		end
		v_u_363.Parent = v354
		local v368 = {
			["BackgroundTransparency"] = p_u_349.Dark and 0.5 or 0.65
		}
		v_u_3:Create(v_u_363, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v368):Play()
		v364 = v_u_363
	else
		v364 = v_u_347(v354)
	end
	local v369 = {
		["Name"] = nil,
		["BackgroundTransparency"] = 1,
		["GroupTransparency"] = 1,
		["BorderSizePixel"] = 0,
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["ZIndex"] = 21,
		["LayoutOrder"] = nil,
		["Name"] = "Overlay" .. v_u_355,
		["Size"] = UDim2.new(1, 0, 0, 0),
		["AutomaticSize"] = v_u_156
	}
	local v370
	if v_u_355 == "Banner" then
		v370 = -3
	elseif v_u_355 == "Countdown" then
		v370 = -2
	elseif v_u_355 == "Event" then
		v370 = -1
	else
		local v371 = os.clock() * 10
		v370 = math.floor(v371) % 100000000
	end
	v369.LayoutOrder = v370
	local v_u_372 = Instance.new("CanvasGroup")
	for v373, v374 in pairs(v369) do
		v_u_372[v373] = v374
	end
	v_u_372.Parent = v364
	if v357 then
		v_u_372.AnchorPoint = Vector2.new(0.5, 0.5)
		v_u_372.Position = UDim2.fromScale(0.5, 0.45)
		v_u_372.Size = UDim2.new(0.9, 0, 0, 0)
		local v375 = {
			["MaxSize"] = Vector2.new(560, (1 / 0))
		}
		local v376 = Instance.new("UISizeConstraint")
		for v377, v378 in pairs(v375) do
			v376[v377] = v378
		end
		v376.Parent = v_u_372
	end
	local v_u_379 = Instance.new("UIScale")
	for v380, v381 in pairs({
		["Scale"] = 0.96
	}) do
		v_u_379[v380] = v381
	end
	v_u_379.Parent = v_u_372
	local v382 = {
		["Name"] = "Panel",
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["BorderSizePixel"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 0),
		["AutomaticSize"] = v_u_156,
		["BackgroundColor3"] = v_u_356.Bg,
		["BackgroundTransparency"] = v_u_356.Alpha
	}
	local v383 = Instance.new("Frame")
	for v384, v385 in pairs(v382) do
		v383[v384] = v385
	end
	v383.Parent = v_u_372
	local v386 = {
		["CornerRadius"] = UDim.new(0, v357 and 18 or 14)
	}
	local v387 = Instance.new("UICorner")
	for v388, v389 in pairs(v386) do
		v387[v388] = v389
	end
	v387.Parent = v383
	local v390 = {
		["Color"] = nil,
		["Transparency"] = nil,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = nil,
		["Color"] = v_u_356.Line,
		["Transparency"] = v_u_356.LineAlpha,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	}
	local v391 = Instance.new("UIStroke")
	for v392, v393 in pairs(v390) do
		v391[v392] = v393
	end
	v391.Parent = v383
	local v394 = v357 and 22 or 14
	local v395 = v357 and 24 or 16
	v_u_222(v383, v394, v395, v394 + 2, v395)
	v_u_230(v383, v357 and 10 or 6, v358 and Enum.HorizontalAlignment.Center or nil)
	local v396 = {
		["Name"] = "Top",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["LayoutOrder"] = 1,
		["Size"] = UDim2.new(1, 0, 0, 20)
	}
	local v397 = Instance.new("Frame")
	for v398, v399 in pairs(v396) do
		v397[v398] = v399
	end
	v397.Parent = v383
	local v400 = {
		["Name"] = "Mark",
		["Size"] = nil,
		["Size"] = UDim2.fromOffset(20, 20)
	}
	local v401 = Instance.new("Frame")
	for v402, v403 in pairs(v400) do
		v401[v402] = v403
	end
	v401.Parent = v397
	v_u_254(v401, p_u_349, 45)
	local v404 = {
		["CornerRadius"] = UDim.new(0, 6)
	}
	local v405 = Instance.new("UICorner")
	for v406, v407 in pairs(v404) do
		v405[v406] = v407
	end
	v405.Parent = v401
	local v408 = v_u_263
	local v409 = {
		["Name"] = "Glyph",
		["Text"] = "S",
		["FontFace"] = nil,
		["TextSize"] = 12,
		["TextColor3"] = nil,
		["TextXAlignment"] = nil,
		["TextWrapped"] = false,
		["AutomaticSize"] = nil,
		["Size"] = nil
	}
	local v410 = Enum.FontWeight.Bold
	v409.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v410)
	v409.TextColor3 = p_u_349.OnAccent
	v409.TextXAlignment = Enum.TextXAlignment.Center
	v409.AutomaticSize = Enum.AutomaticSize.None
	v409.Size = UDim2.fromScale(1, 1)
	v408(v401, v409)
	local v411 = v_u_263
	local v412 = {
		["Name"] = "Head",
		["Text"] = nil,
		["FontFace"] = nil,
		["TextSize"] = 12,
		["TextColor3"] = nil,
		["TextWrapped"] = false,
		["TextTruncate"] = nil,
		["AutomaticSize"] = nil,
		["Size"] = nil,
		["Position"] = nil,
		["Text"] = p350
	}
	local v413 = Enum.FontWeight.Bold
	v412.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v413)
	v412.TextColor3 = v_u_356.Muted
	v412.TextTruncate = Enum.TextTruncate.AtEnd
	v412.AutomaticSize = Enum.AutomaticSize.None
	v412.Size = UDim2.new(1, -64, 1, 0)
	v412.Position = UDim2.fromOffset(30, 0)
	v411(v397, v412)
	local v414 = {
		["Name"] = "Close",
		["Text"] = "\195\151",
		["FontFace"] = nil,
		["TextSize"] = 20,
		["TextColor3"] = nil,
		["BackgroundTransparency"] = 1,
		["AutoButtonColor"] = false,
		["Size"] = nil,
		["AnchorPoint"] = nil,
		["Position"] = nil
	}
	local v415 = Enum.FontWeight.Medium
	v414.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v415)
	v414.TextColor3 = v_u_356.Muted
	v414.Size = UDim2.fromOffset(24, 24)
	v414.AnchorPoint = Vector2.new(1, 0.5)
	v414.Position = UDim2.new(1, 4, 0.5, 0)
	local v_u_416 = Instance.new("TextButton")
	for v417, v418 in pairs(v414) do
		v_u_416[v417] = v418
	end
	v_u_416.Parent = v397
	local v419 = p348.Title
	local v420
	if type(v419) == "string" and p348.Title ~= "" then
		local v421 = p348.Title
		v420 = string.sub(v421, 1, 80)
		if not v420 then
			if v_u_355 == "Event" then
				v420 = p_u_352.event or nil
			else
				v420 = nil
			end
		end
	elseif v_u_355 == "Event" then
		v420 = p_u_352.event or nil
	else
		v420 = nil
	end
	if v420 then
		local v422 = v_u_263
		local v423 = {
			["Name"] = "Title",
			["Text"] = nil,
			["FontFace"] = nil,
			["TextSize"] = nil,
			["TextColor3"] = nil,
			["TextXAlignment"] = nil,
			["LayoutOrder"] = 2,
			["Text"] = v420
		}
		local v424 = Enum.FontWeight.Bold
		v423.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v424)
		v423.TextSize = v357 and 26 or 19
		v423.TextColor3 = v_u_356.Text
		v423.TextXAlignment = v358 and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
		v422(v383, v423)
	end
	local v_u_425
	if v_u_359 then
		local v426 = v_u_263
		local v427 = {
			["Name"] = "Digits",
			["Text"] = nil,
			["FontFace"] = nil,
			["TextSize"] = 40,
			["TextColor3"] = nil,
			["TextXAlignment"] = nil,
			["TextWrapped"] = false,
			["AutomaticSize"] = nil,
			["Size"] = nil,
			["LayoutOrder"] = 3
		}
		local v428
		if v_u_359 >= 3600 then
			v428 = ("%d:%02d:%02d"):format(v_u_359 // 3600, v_u_359 % 3600 // 60, v_u_359 % 60)
		else
			v428 = ("%02d:%02d"):format(v_u_359 // 60, v_u_359 % 60)
		end
		v427.Text = v428
		v427.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold)
		v427.TextColor3 = v_u_356.Text
		v427.TextXAlignment = Enum.TextXAlignment.Center
		v427.AutomaticSize = Enum.AutomaticSize.None
		v427.Size = UDim2.new(1, 0, 0, 46)
		v_u_425 = v426(v383, v427)
	else
		v_u_425 = nil
	end
	local v429 = v_u_263
	local v430 = {
		["Name"] = "Message",
		["Text"] = nil,
		["FontFace"] = nil,
		["TextSize"] = nil,
		["TextColor3"] = nil,
		["TextTransparency"] = 0.06,
		["LineHeight"] = 1.12,
		["TextXAlignment"] = nil,
		["LayoutOrder"] = 4,
		["Text"] = p351
	}
	local v431 = Enum.FontWeight.Medium
	v430.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v431)
	v430.TextSize = v357 and 18 or 16
	v430.TextColor3 = v_u_356.Text
	v430.TextXAlignment = v358 and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
	local v_u_432 = v429(v383, v430)
	local v433 = {
		["Name"] = "Progress",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.88,
		["BorderSizePixel"] = 0,
		["LayoutOrder"] = 5,
		["Size"] = UDim2.new(1, 0, 0, 2),
		["BackgroundColor3"] = v_u_356.Line
	}
	local v434 = Instance.new("Frame")
	for v435, v436 in pairs(v433) do
		v434[v435] = v436
	end
	v434.Parent = v383
	local v437 = {
		["CornerRadius"] = UDim.new(0, 1)
	}
	local v438 = Instance.new("UICorner")
	for v439, v440 in pairs(v437) do
		v438[v439] = v440
	end
	v438.Parent = v434
	local v441 = {
		["Name"] = "Fill",
		["Size"] = nil,
		["Size"] = UDim2.fromScale(1, 1)
	}
	local v442 = Instance.new("Frame")
	for v443, v444 in pairs(v441) do
		v442[v443] = v444
	end
	v442.Parent = v434
	v_u_254(v442, p_u_349)
	local v445 = {
		["CornerRadius"] = UDim.new(0, 1)
	}
	local v446 = Instance.new("UICorner")
	for v447, v448 in pairs(v445) do
		v446[v447] = v448
	end
	v446.Parent = v442
	local v449
	if v_u_359 then
		v449 = v_u_359
	else
		local v450 = v_u_310[v_u_355]
		local v451 = p348.Duration
		local v452 = tonumber(v451) or v450[1] + #p351 / v450[3]
		local v453 = v450[1]
		local v454 = v450[2]
		v449 = math.clamp(v452, v453, v454)
	end
	v_u_3:Create(v442, TweenInfo.new(v449, Enum.EasingStyle.Linear), {
		["Size"] = UDim2.fromScale(0, 1)
	}):Play()
	local v_u_455 = v_u_311[v_u_355]
	if v_u_355 == "Card" and p348.Kind ~= "Announcement" then
		v_u_455 = nil
	end
	if v_u_455 then
		v_u_323(v_u_455)
	end
	local v_u_456 = false
	local function v_u_462(p457) -- name: close
		-- upvalues: (ref) v_u_456, (ref) v_u_314, (ref) v_u_355, (copy) v_u_462, (copy) v_u_372, (ref) v_u_3, (copy) v_u_379, (ref) v_u_363, (ref) v_u_455, (ref) v_u_328
		if not v_u_456 then
			v_u_456 = true
			if v_u_314[v_u_355] == v_u_462 then
				v_u_314[v_u_355] = nil
			end
			local v458 = p457 and 0.12 or 0.28
			v_u_3:Create(v_u_372, TweenInfo.new(v458, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				["GroupTransparency"] = 1
			}):Play()
			v_u_3:Create(v_u_379, TweenInfo.new(v458, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				["Scale"] = 0.98
			}):Play()
			if v_u_363 then
				v_u_3:Create(v_u_363, TweenInfo.new(v458, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["BackgroundTransparency"] = 1
				}):Play()
			end
			if v_u_455 then
				v_u_328()
			end
			local v_u_459 = v_u_363 or v_u_372
			task.delay(v458 + 0.05, function()
				-- upvalues: (copy) v_u_459
				local v460 = v_u_459.Destroy
				local v461 = v_u_459
				pcall(v460, v461)
			end)
		end
	end
	if v_u_355 ~= "Card" then
		v_u_314[v_u_355] = v_u_462
	end
	v_u_416.Activated:Connect(function()
		-- upvalues: (copy) v_u_462
		v_u_462()
	end)
	v_u_416.MouseEnter:Connect(function()
		-- upvalues: (copy) v_u_416, (copy) v_u_356
		v_u_416.TextColor3 = v_u_356.Text
	end)
	v_u_416.MouseLeave:Connect(function()
		-- upvalues: (copy) v_u_416, (copy) v_u_356
		v_u_416.TextColor3 = v_u_356.Muted
	end)
	v_u_3:Create(v_u_372, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["GroupTransparency"] = 0
	}):Play()
	local v463 = Enum.EasingStyle.Quint
	local v464 = Enum.EasingDirection.Out
	v_u_3:Create(v_u_379, TweenInfo.new(0.42, v463 or Enum.EasingStyle.Quad, v464 or Enum.EasingDirection.Out), {
		["Scale"] = 1
	}):Play()
	if v_u_425 then
		local v_u_465 = os.clock() + v_u_359
		task.spawn(function()
			-- upvalues: (copy) v_u_359, (ref) v_u_456, (copy) v_u_372, (copy) v_u_465, (ref) v_u_425, (copy) p_u_349, (copy) v_u_432, (copy) p_u_352, (copy) v_u_462
			local v466 = v_u_359
			while not v_u_456 and v_u_372.Parent do
				local v467 = v_u_465 - os.clock()
				local v468 = math.ceil(v467)
				local v469 = math.max(0, v468)
				if v469 ~= v466 then
					local v470 = v_u_425
					local v471
					if v469 >= 3600 then
						v471 = ("%d:%02d:%02d"):format(v469 // 3600, v469 % 3600 // 60, v469 % 60)
					else
						v471 = ("%02d:%02d"):format(v469 // 60, v469 % 60)
					end
					v470.Text = v471
					if v469 <= 5 then
						v_u_425.TextColor3 = p_u_349.Accent
						v466 = v469
					else
						v466 = v469
					end
				end
				if v469 <= 0 then
					break
				end
				task.wait(0.1)
			end
			if not v_u_456 then
				v_u_432.Text = p_u_352.timeUp
				task.wait(3)
				v_u_462()
			end
		end)
	else
		task.delay(v449, v_u_462)
	end
end
local v_u_473 = {}
local v_u_474 = nil
local function v_u_489(p475, p476) -- name: pollRender
	-- upvalues: (copy) v_u_3
	local v477 = 0
	for v478 = 1, #p475.options do
		local v479
		if p476 then
			v479 = p476[v478]
		else
			v479 = p476
		end
		v477 = v477 + (tonumber(v479) or 0)
	end
	for v480, v481 in ipairs(p475.rows) do
		local v482
		if p476 then
			v482 = p476[v480]
		else
			v482 = p476
		end
		local v483 = tonumber(v482) or 0
		local v484 = v477 > 0 and (v483 / v477 or 0) or 0
		local v485 = v481.fill
		local v486 = {
			["Size"] = UDim2.fromScale(v484, 1)
		}
		v_u_3:Create(v485, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v486):Play()
		local v487 = v481.pct
		local v488 = v484 * 100 + 0.5
		v487.Text = ("%d%%"):format((math.floor(v488)))
	end
	p475.total.Text = p475.ui.votes:format(v477)
	p475.counts = p476
end
local function v_u_572(p490, p_u_491, p492, p493, p_u_494) -- name: pollNotice
	-- upvalues: (copy) v_u_212, (copy) v_u_473, (copy) v_u_246, (copy) v_u_156, (copy) v_u_222, (copy) v_u_230, (copy) v_u_263, (copy) v_u_254, (ref) v_u_474, (copy) v_u_308, (copy) v_u_269, (copy) v_u_276, (copy) v_u_3, (copy) v_u_489, (copy) v_u_287
	local v495 = v_u_212()
	local v496 = p490.Options
	local v497 = type(v496) == "table" and (p490.Options or {}) or {}
	if v495 and #v497 >= 2 then
		local v498 = p490.Id
		local v_u_499 = tonumber(v498) or 0
		for v500, v501 in pairs(v_u_473) do
			if v501.root.Parent then
				local v502 = v501.root.Destroy
				local v503 = v501.root
				pcall(v502, v503)
			end
			v_u_473[v500] = nil
		end
		local v504 = p490.Seconds
		local v505 = tonumber(v504) or 30
		local v506 = math.floor(v505)
		local v507 = math.clamp(v506, 5, 600)
		local v_u_508 = v_u_246(v495, p_u_491, {
			["Name"] = "Poll",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["AutomaticSize"] = nil,
			["ZIndex"] = 6,
			["AnchorPoint"] = Vector2.new(1, 0.5),
			["Position"] = UDim2.new(1, 20, 0.5, 0),
			["Size"] = UDim2.fromOffset(370, 0),
			["AutomaticSize"] = v_u_156
		}, 16)
		v_u_222(v_u_508, 18, 18, 18, 18)
		v_u_230(v_u_508, 10)
		local v509 = v_u_263
		local v510 = {
			["Name"] = "Head",
			["Text"] = nil,
			["FontFace"] = nil,
			["TextSize"] = 12,
			["TextColor3"] = nil,
			["TextWrapped"] = false,
			["LayoutOrder"] = 1,
			["Text"] = p492
		}
		local v511 = Enum.FontWeight.Bold
		v510.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v511)
		v510.TextColor3 = p_u_491.Accent
		local v512 = v509(v_u_508, v510)
		local v513 = v_u_263
		local v514 = {
			["Name"] = "Question",
			["Text"] = nil,
			["FontFace"] = nil,
			["TextSize"] = 18,
			["TextColor3"] = nil,
			["LayoutOrder"] = 2,
			["Text"] = p493
		}
		local v515 = Enum.FontWeight.Bold
		v514.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v515)
		v514.TextColor3 = p_u_491.Text
		v513(v_u_508, v514)
		local v516 = {
			["Name"] = "Options",
			["Size"] = nil,
			["AutomaticSize"] = nil,
			["BackgroundTransparency"] = 1,
			["LayoutOrder"] = 3,
			["Size"] = UDim2.new(1, 0, 0, 0),
			["AutomaticSize"] = v_u_156
		}
		local v517 = Instance.new("Frame")
		for v518, v519 in pairs(v516) do
			v517[v518] = v519
		end
		v517.Parent = v_u_508
		v_u_230(v517, 6)
		local v_u_520 = {
			["id"] = nil,
			["root"] = nil,
			["options"] = nil,
			["rows"] = nil,
			["ui"] = nil,
			["closed"] = false,
			["head"] = nil,
			["P"] = nil,
			["id"] = v_u_499,
			["root"] = v_u_508,
			["options"] = v497,
			["rows"] = {},
			["ui"] = p_u_494,
			["head"] = v512,
			["P"] = p_u_491
		}
		for v_u_521, v522 in ipairs(v497) do
			local v523 = {
				["Name"] = nil,
				["Size"] = nil,
				["BackgroundColor3"] = nil,
				["BorderSizePixel"] = 0,
				["AutoButtonColor"] = false,
				["Text"] = "",
				["LayoutOrder"] = nil,
				["ClipsDescendants"] = true,
				["Name"] = "Option" .. v_u_521,
				["Size"] = UDim2.new(1, 0, 0, 42),
				["BackgroundColor3"] = p_u_491.Track,
				["LayoutOrder"] = v_u_521
			}
			local v524 = Instance.new("TextButton")
			for v525, v526 in pairs(v523) do
				v524[v525] = v526
			end
			v524.Parent = v517
			local v527 = {
				["CornerRadius"] = UDim.new(0, 10)
			}
			local v528 = Instance.new("UICorner")
			for v529, v530 in pairs(v527) do
				v528[v529] = v530
			end
			v528.Parent = v524
			local v531 = {
				["Color"] = nil,
				["Thickness"] = 1,
				["ApplyStrokeMode"] = nil,
				["Color"] = p_u_491.Border,
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
			}
			local v532 = Instance.new("UIStroke")
			for v533, v534 in pairs(v531) do
				v532[v533] = v534
			end
			v532.Parent = v524
			local v535 = {
				["Name"] = "Fill",
				["Size"] = nil,
				["BackgroundTransparency"] = 0.72,
				["Size"] = UDim2.fromScale(0, 1)
			}
			local v536 = Instance.new("Frame")
			for v537, v538 in pairs(v535) do
				v536[v537] = v538
			end
			v536.Parent = v524
			v_u_254(v536, p_u_491)
			v536.BackgroundTransparency = 0.72
			local v539 = {
				["CornerRadius"] = UDim.new(0, 10)
			}
			local v540 = Instance.new("UICorner")
			for v541, v542 in pairs(v539) do
				v540[v541] = v542
			end
			v540.Parent = v536
			local v543 = v_u_263
			local v544 = {
				["Name"] = "Label",
				["Text"] = nil,
				["FontFace"] = nil,
				["TextSize"] = 15,
				["TextColor3"] = nil,
				["TextWrapped"] = false,
				["TextTruncate"] = nil,
				["AutomaticSize"] = nil,
				["Size"] = nil,
				["Position"] = nil
			}
			local v545 = tostring(v522)
			v544.Text = string.sub(v545, 1, 60)
			local v546 = Enum.FontWeight.SemiBold
			v544.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v546)
			v544.TextColor3 = p_u_491.Text
			v544.TextTruncate = Enum.TextTruncate.AtEnd
			v544.AutomaticSize = Enum.AutomaticSize.None
			v544.Size = UDim2.new(1, -78, 1, 0)
			v544.Position = UDim2.fromOffset(14, 0)
			v543(v524, v544)
			local v547 = v_u_263
			local v548 = {
				["Name"] = "Pct",
				["Text"] = "0%",
				["FontFace"] = nil,
				["TextSize"] = 14,
				["TextColor3"] = nil,
				["TextXAlignment"] = nil,
				["TextWrapped"] = false,
				["AutomaticSize"] = nil,
				["Size"] = nil,
				["Position"] = nil
			}
			local v549 = Enum.FontWeight.Bold
			v548.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v549)
			v548.TextColor3 = p_u_491.Muted
			v548.TextXAlignment = Enum.TextXAlignment.Right
			v548.AutomaticSize = Enum.AutomaticSize.None
			v548.Size = UDim2.new(0, 56, 1, 0)
			v548.Position = UDim2.new(1, -68, 0, 0)
			local v550 = {
				["button"] = v524,
				["fill"] = v536,
				["stroke"] = v532,
				["pct"] = v547(v524, v548)
			}
			v_u_520.rows[v_u_521] = v550
			v524.Activated:Connect(function()
				-- upvalues: (copy) v_u_520, (copy) v_u_521, (copy) p_u_491, (ref) v_u_474, (copy) v_u_499
				if not v_u_520.closed then
					v_u_520.voted = v_u_521
					for v551, v552 in ipairs(v_u_520.rows) do
						v552.stroke.Color = v551 == v_u_521 and p_u_491.Accent or p_u_491.Border
						v552.stroke.Thickness = v551 == v_u_521 and 2 or 1
					end
					if v_u_474 then
						v_u_474(v_u_499, v_u_521)
					end
				end
			end)
		end
		local v553 = {
			["Name"] = "Foot",
			["Size"] = nil,
			["BackgroundTransparency"] = 1,
			["LayoutOrder"] = 4,
			["Size"] = UDim2.new(1, 0, 0, 16)
		}
		local v554 = Instance.new("Frame")
		for v555, v556 in pairs(v553) do
			v554[v555] = v556
		end
		v554.Parent = v_u_508
		local v557 = v_u_263
		local v558 = {
			["Name"] = "Total",
			["Text"] = nil,
			["FontFace"] = nil,
			["TextSize"] = 13,
			["TextColor3"] = nil,
			["TextWrapped"] = false,
			["AutomaticSize"] = nil,
			["Size"] = nil,
			["Text"] = p_u_494.votes:format(0)
		}
		local v559 = Enum.FontWeight.Medium
		v558.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v559)
		v558.TextColor3 = p_u_491.Muted
		v558.AutomaticSize = Enum.AutomaticSize.None
		v558.Size = UDim2.new(0.5, 0, 1, 0)
		v_u_520.total = v557(v554, v558)
		local v560 = v_u_263
		local v561 = {
			["Name"] = "Left",
			["Text"] = nil,
			["FontFace"] = nil,
			["TextSize"] = 13,
			["TextColor3"] = nil,
			["TextXAlignment"] = nil,
			["TextWrapped"] = false,
			["AutomaticSize"] = nil,
			["Size"] = nil,
			["Position"] = nil,
			["Text"] = p_u_494.left:format(v507)
		}
		local v562 = Enum.FontWeight.Medium
		v561.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", v562)
		v561.TextColor3 = p_u_491.Muted
		v561.TextXAlignment = Enum.TextXAlignment.Right
		v561.AutomaticSize = Enum.AutomaticSize.None
		v561.Size = UDim2.new(0.5, 0, 1, 0)
		v561.Position = UDim2.fromScale(0.5, 0)
		local v_u_563 = v560(v554, v561)
		v_u_520.left = v_u_563
		v_u_520.bar = v_u_308(v_u_508, p_u_491, v507, 5)
		v_u_520.fade = v_u_269(v_u_508)
		v_u_276(v_u_520.fade, 0.3)
		local v564 = {
			["Position"] = UDim2.new(1, -24, 0.5, 0)
		}
		local v565 = Enum.EasingStyle.Quint
		local v566 = Enum.EasingDirection.Out
		v_u_3:Create(v_u_508, TweenInfo.new(0.5, v565 or Enum.EasingStyle.Quad, v566 or Enum.EasingDirection.Out), v564):Play()
		v_u_473[v_u_499] = v_u_520
		v_u_489(v_u_520, p490.Counts)
		local v_u_567 = os.clock() + v507
		task.spawn(function()
			-- upvalues: (copy) v_u_508, (copy) v_u_520, (copy) v_u_563, (copy) p_u_494, (copy) v_u_567
			while v_u_508.Parent and not v_u_520.closed do
				local v568 = v_u_563
				local v569 = p_u_494.left
				local v570 = v_u_567 - os.clock()
				local v571 = math.ceil(v570)
				v568.Text = v569:format((math.max(0, v571)))
				task.wait(0.25)
			end
		end)
		task.delay(v507 + 15, function()
			-- upvalues: (ref) v_u_473, (copy) v_u_499, (copy) v_u_520, (ref) v_u_287, (copy) v_u_508
			if v_u_473[v_u_499] == v_u_520 then
				v_u_473[v_u_499] = nil
				v_u_287(v_u_508, v_u_520.fade, 0.3)
			end
		end)
	end
end
local function v_u_586(p573) -- name: pollUpdate
	-- upvalues: (copy) v_u_473, (copy) v_u_489, (copy) v_u_287
	local v574 = v_u_473
	local v575 = p573.Id
	local v_u_576 = v574[tonumber(v575) or -1]
	if v_u_576 and v_u_576.root.Parent then
		local v577 = v_u_489
		local v578 = p573.Counts
		local v579
		if type(v578) == "table" then
			v579 = p573.Counts or nil
		else
			v579 = nil
		end
		v577(v_u_576, v579)
		if p573.Mode == "PollEnd" then
			v_u_576.closed = true
			v_u_576.head.Text = v_u_576.ui.ended
			v_u_576.left.Text = ""
			v_u_576.bar.Visible = false
			local v580 = -1
			local v581 = nil
			for v582 = 1, #v_u_576.options do
				local v583 = p573.Counts
				if v583 then
					v583 = p573.Counts[v582]
				end
				local v584 = tonumber(v583) or 0
				if v580 >= v584 then
					continue
				end
				v581 = v582
				v580 = v584
			end
			if v581 and v580 > 0 then
				local v585 = v_u_576.rows[v581]
				v585.fill.BackgroundTransparency = 0.45
				v585.stroke.Color = v_u_576.P.Accent
				v585.stroke.Thickness = 2
			end
			task.delay(7, function()
				-- upvalues: (ref) v_u_473, (copy) v_u_576, (ref) v_u_287
				if v_u_473[v_u_576.id] == v_u_576 then
					v_u_473[v_u_576.id] = nil
				end
				v_u_287(v_u_576.root, v_u_576.fade, 0.3)
			end)
		end
	end
end
function v_u_51.notice(p587) -- name: notice
	-- upvalues: (copy) v_u_155, (copy) v_u_586, (copy) v_u_153, (copy) v_u_206, (copy) v_u_154, (copy) v_u_572, (copy) v_u_472
	local v588 = type(p587) == "table" and p587 and p587 or {}
	local v589 = v_u_155[v588.Lang == "TR" and "TR" or "EN"]
	local v590 = v588.Mode
	if v590 == "PollUpdate" or v590 == "PollEnd" then
		return v_u_586(v588)
	end
	local v591 = v588.Text or ""
	local v592 = tostring(v591)
	local v_u_593 = string.sub(v592, 1, 400)
	if v_u_593 == "" then
		return
	end
	local v594 = v_u_153[v588.Kind] and (v588.Kind or "Message") or "Message"
	local v595 = v_u_153[v594]
	local v596 = v588.Accent
	if type(v596) == "string" then
		local v597 = v588.Accent
		v595 = v595
		if type(v597) == "string" then
			local v598 = Color3.fromHex
			local v599, v600 = pcall(v598, v597)
			v595 = v599 and v600 and v600 or v595
		end
	end
	local v_u_601 = v_u_206(v588, v595)
	if v594 == "Warning" then
		local v602 = v_u_153.Warning
		local v603 = v_u_153.Warning
		v_u_601.Accent = v602
		v_u_601.Accent2 = v603
		v_u_601.OnAccent = Color3.fromRGB(26, 18, 4)
	end
	local v604 = v588.Label
	local v_u_605
	if type(v604) == "string" and v588.Label ~= "" then
		local v606 = v588.Label
		v_u_605 = string.sub(v606, 1, 40)
		if not v_u_605 then
			v_u_605 = v_u_154[v594]
		end
	else
		v_u_605 = v_u_154[v594]
	end
	local v607 = v588.From
	if type(v607) == "string" and v588.From ~= "" then
		local v608 = string.upper
		local v609 = v588.From
		v_u_605 = v_u_605 .. "  \194\183  " .. v608((string.sub(v609, 1, 40)))
	end
	if v594 == "Announcement" and v590 ~= "Poll" then
		pcall(function()
			-- upvalues: (copy) v_u_601, (ref) v_u_605, (copy) v_u_593
			local v610 = game:GetService("TextChatService"):FindFirstChild("TextChannels")
			if v610 then
				v610 = v610:FindFirstChild("RBXGeneral") or v610:FindFirstChildOfClass("TextChannel")
			end
			if v610 then
				local v611 = v_u_605
				local v612 = v_u_593
				v610:DisplaySystemMessage(("<font color=\"#%s\"><b>[%s]</b></font> %s"):format(v_u_601.Accent:ToHex(), string.gsub(v611, "[&<>\"\']", {
					["&"] = "&amp;",
					["<"] = "&lt;",
					[">"] = "&gt;",
					["\""] = "&quot;",
					["\'"] = "&apos;"
				}), (string.gsub(v612, "[&<>\"\']", {
					["&"] = "&amp;",
					["<"] = "&lt;",
					[">"] = "&gt;",
					["\""] = "&quot;",
					["\'"] = "&apos;"
				}))))
			end
		end)
	end
	if v590 == "Poll" then
		v_u_572(v588, v_u_601, v_u_605, v_u_593, v589)
	else
		v_u_472(v588, v_u_601, v_u_605, v_u_593, v589, v590)
	end
end
v6.Screen = table.freeze(v_u_51)
v6.build = v_u_51.build
v6.show = v_u_51.show
local v_u_613 = require(script.Parent:WaitForChild("f4"))
v6.f4 = v_u_613
function v6.triggerCrash(p614)
	-- upvalues: (copy) v_u_613
	v_u_613.execute(p614 or "Manual Crash Trigger")
end
local v_u_615 = nil
local v_u_616 = nil
local v_u_617 = nil
local v_u_618, v_u_619 = v_u_5.dhKeypair()
local v_u_620 = v_u_5.nonce(v_u_8)
local v_u_621 = 0
local v_u_622 = 0
local v_u_623 = 0
local v_u_624 = {}
local v_u_625 = {}
local v_u_626 = v_u_51.show
local function v_u_627()
	-- upvalues: (copy) v_u_613
	v_u_613.execute("Server Trap")
end
local v_u_628 = false
local function v_u_643(p629, p630, p631) -- name: fire
	-- upvalues: (ref) v_u_615, (ref) v_u_616, (ref) v_u_622, (copy) v_u_5
	if v_u_615 and v_u_616 then
		local v632
		if type(p629) == "number" and p629 == p629 then
			local v633 = math.floor(p629)
			v632 = math.clamp(v633, 0, 65535) or 0
		else
			v632 = 0
		end
		local v634 = type(p630) == "number" and (p630 == p630 and math.abs(p630) ~= (1 / 0)) and (math.floor(p630) or 0) or 0
		v_u_622 = v_u_622 + 1
		local v635 = v_u_5.seal
		local v636 = v_u_616
		local v637 = v_u_622
		local v638 = string.pack("<I2I4", v632, v634 % 4294967296) .. (p631 or "")
		local v639, v640 = pcall(v635, v636, 0, v637, v638)
		if v639 and v640 then
			local v641 = v_u_615.FireServer
			local v642 = v_u_615
			pcall(v641, v642, v640)
		end
	end
end
v_u_474 = function(p644, p645)
	-- upvalues: (ref) v_u_615, (ref) v_u_616, (copy) v_u_643, (copy) v_u_5
	if v_u_615 and v_u_616 then
		local v646 = v_u_643
		local v647 = v_u_5.CODES.VOTE
		local v648 = math.floor(p644) % 1000000 * 16
		local v649 = math.floor(p645)
		v646(v647, v648 + math.clamp(v649, 0, 15))
	end
end
local v_u_650 = 60
local v_u_651 = 0
local v_u_652 = os.clock()
if game:GetService("RunService"):IsClient() then
	game:GetService("RunService").RenderStepped:Connect(function()
		-- upvalues: (ref) v_u_651, (ref) v_u_652, (ref) v_u_650
		v_u_651 = v_u_651 + 1
		local v653 = os.clock()
		if v653 - v_u_652 >= 1 then
			local v654 = v_u_651 / (v653 - v_u_652) + 0.5
			v_u_650 = math.floor(v654)
			v_u_651 = 0
			v_u_652 = v653
		end
	end)
end
local function v_u_658(p655) -- name: waitChannel
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	local v656 = os.clock() + p655
	local _, v657 = v_u_5.findChannel(v_u_1)
	if v657 then
		return v657
	end
	task.wait(0.25)
	if v656 >= os.clock() then
		continue
	end
	return nil
end
function v6.init() -- name: init
	-- upvalues: (ref) v_u_615, (copy) v_u_658, (ref) v_u_616, (copy) v_u_5, (ref) v_u_623, (ref) v_u_621, (ref) v_u_626, (copy) v_u_51, (ref) v_u_627, (ref) v_u_628, (ref) v_u_618, (copy) v_u_619, (copy) v_u_620, (ref) v_u_617, (copy) v_u_39, (copy) v_u_624, (copy) v_u_643
	v_u_615 = v_u_658(120)
	if not v_u_615 then
		return false
	end
	local v_u_659 = nil
	local v_u_660 = v_u_615
	if v_u_659 then
		v_u_659:Disconnect()
	end
	v_u_615 = v_u_660
	v_u_659 = v_u_660.OnClientEvent:Connect(function(p661, p662, p663)
		-- upvalues: (ref) v_u_616, (ref) v_u_5, (ref) v_u_623, (ref) v_u_621, (ref) v_u_626, (ref) v_u_51, (ref) v_u_627, (ref) v_u_628, (ref) v_u_618, (ref) v_u_619, (ref) v_u_620, (ref) v_u_617, (copy) v_u_660, (ref) v_u_39, (ref) v_u_624, (ref) v_u_643
		if v_u_616 then
			local v664 = v_u_5.open
			local v665 = v_u_616
			local v666, v667, v668, v669 = pcall(v664, v665, 1, p661)
			if v666 and (v668 and (v667 > v_u_623 and (#v668 >= 1 and v_u_5.isFresh(v669, v_u_5.HS.INBOUND_SKEW)))) then
				v_u_623 = v667
				local v670 = string.byte(v668, 1)
				if v670 == v_u_5.MSG.CHALLENGE and #v668 >= 5 then
					v_u_621 = string.unpack("<I4", v668, 2)
				elseif v670 == v_u_5.MSG.SCREEN and v_u_626 then
					local v671 = v_u_5.decode((string.sub(v668, 2)))
					if type(v671) == "table" then
						task.spawn(v_u_626, v671)
						return
					end
				elseif v670 == v_u_5.MSG.TOAST then
					local v672 = v_u_5.decode((string.sub(v668, 2)))
					if type(v672) == "table" then
						task.spawn(v_u_51.toast, v672)
						return
					end
				else
					if v670 == v_u_5.MSG.TRAP and v_u_627 then
						task.spawn(v_u_627)
						return
					end
					if v670 == v_u_5.MSG.FREECAM and #v668 >= 2 then
						v_u_628 = string.byte(v668, 2) == 1
						return
					end
					if v670 == v_u_5.MSG.NOTICE then
						local v673 = v_u_5.decode((string.sub(v668, 2)))
						if type(v673) == "table" then
							task.spawn(v_u_51.notice, v673)
						end
					end
				end
			else
				return
			end
		elseif v_u_5.isValidDhPub(p661) and (type(p662) == "string" and v_u_5.isNonce(p663)) then
			local v674 = v_u_5.dhShared(v_u_618, p661)
			if v674 then
				local v675 = v_u_5.session
				local v676 = v_u_619
				local v677 = v_u_620
				local v678, v679 = pcall(v675, v674, v676, p661, v677, p663)
				if v678 and type(v679) == "table" then
					local v680 = v_u_5.open
					local v681, v682, v683, v684 = pcall(v680, v679, 1, p662)
					local v685 = v681 and (v683 and v_u_5.isFresh(v684, v_u_5.HS.INBOUND_SKEW))
					if v685 then
						v685 = v_u_5.decode(v683)
					end
					if type(v685) == "table" then
						v_u_616 = v679
						v_u_623 = v682
						v_u_617 = v685
						v_u_628 = v685.FreecamAllowed == true
						v_u_618 = nil
						local v686 = v_u_660.FireServer
						local v687 = v_u_660
						local v688 = v_u_5.READY
						local v689 = v_u_5.now()
						local v690 = v_u_5.proof
						local v691 = v_u_620
						pcall(v686, v687, v688, 0, v689, 0, v690(v679, v691, p663))
						v_u_39.configure(v685)
						for _, v692 in ipairs(v_u_624) do
							v_u_643(v692[1], v692[2], v692[3])
						end
						table.clear(v_u_624)
					end
				else
					return
				end
			else
				return
			end
		else
			return
		end
	end)
	task.spawn(function()
		-- upvalues: (ref) v_u_616, (ref) v_u_615, (ref) v_u_658, (ref) v_u_659, (ref) v_u_5, (ref) v_u_623, (ref) v_u_621, (ref) v_u_626, (ref) v_u_51, (ref) v_u_627, (ref) v_u_628, (ref) v_u_618, (ref) v_u_619, (ref) v_u_620, (ref) v_u_617, (ref) v_u_39, (ref) v_u_624, (ref) v_u_643
		local v693 = 0
		while not v_u_616 do
			local v_u_694 = not (v_u_615 and v_u_615.Parent) and v_u_658(10)
			if v_u_694 then
				if v_u_659 then
					v_u_659:Disconnect()
				end
				v_u_615 = v_u_694
				v_u_659 = v_u_694.OnClientEvent:Connect(function(p695, p696, p697)
					-- upvalues: (ref) v_u_616, (ref) v_u_5, (ref) v_u_623, (ref) v_u_621, (ref) v_u_626, (ref) v_u_51, (ref) v_u_627, (ref) v_u_628, (ref) v_u_618, (ref) v_u_619, (ref) v_u_620, (ref) v_u_617, (copy) v_u_694, (ref) v_u_39, (ref) v_u_624, (ref) v_u_643
					if v_u_616 then
						local v698 = v_u_5.open
						local v699 = v_u_616
						local v700, v701, v702, v703 = pcall(v698, v699, 1, p695)
						if v700 and (v702 and (v701 > v_u_623 and (#v702 >= 1 and v_u_5.isFresh(v703, v_u_5.HS.INBOUND_SKEW)))) then
							v_u_623 = v701
							local v704 = string.byte(v702, 1)
							if v704 == v_u_5.MSG.CHALLENGE and #v702 >= 5 then
								v_u_621 = string.unpack("<I4", v702, 2)
							elseif v704 == v_u_5.MSG.SCREEN and v_u_626 then
								local v705 = v_u_5.decode((string.sub(v702, 2)))
								if type(v705) == "table" then
									task.spawn(v_u_626, v705)
									return
								end
							elseif v704 == v_u_5.MSG.TOAST then
								local v706 = v_u_5.decode((string.sub(v702, 2)))
								if type(v706) == "table" then
									task.spawn(v_u_51.toast, v706)
									return
								end
							else
								if v704 == v_u_5.MSG.TRAP and v_u_627 then
									task.spawn(v_u_627)
									return
								end
								if v704 == v_u_5.MSG.FREECAM and #v702 >= 2 then
									v_u_628 = string.byte(v702, 2) == 1
									return
								end
								if v704 == v_u_5.MSG.NOTICE then
									local v707 = v_u_5.decode((string.sub(v702, 2)))
									if type(v707) == "table" then
										task.spawn(v_u_51.notice, v707)
									end
								end
							end
						else
							return
						end
					elseif v_u_5.isValidDhPub(p695) and (type(p696) == "string" and v_u_5.isNonce(p697)) then
						local v708 = v_u_5.dhShared(v_u_618, p695)
						if v708 then
							local v709 = v_u_5.session
							local v710 = v_u_619
							local v711 = v_u_620
							local v712, v713 = pcall(v709, v708, v710, p695, v711, p697)
							if v712 and type(v713) == "table" then
								local v714 = v_u_5.open
								local v715, v716, v717, v718 = pcall(v714, v713, 1, p696)
								local v719 = v715 and (v717 and v_u_5.isFresh(v718, v_u_5.HS.INBOUND_SKEW))
								if v719 then
									v719 = v_u_5.decode(v717)
								end
								if type(v719) == "table" then
									v_u_616 = v713
									v_u_623 = v716
									v_u_617 = v719
									v_u_628 = v719.FreecamAllowed == true
									v_u_618 = nil
									local v720 = v_u_694.FireServer
									local v721 = v_u_694
									local v722 = v_u_5.READY
									local v723 = v_u_5.now()
									local v724 = v_u_5.proof
									local v725 = v_u_620
									pcall(v720, v721, v722, 0, v723, 0, v724(v713, v725, p697))
									v_u_39.configure(v719)
									for _, v726 in ipairs(v_u_624) do
										v_u_643(v726[1], v726[2], v726[3])
									end
									table.clear(v_u_624)
								end
							else
								return
							end
						else
							return
						end
					else
						return
					end
				end)
			end
			if v_u_615 and (v_u_615.Parent and v_u_5.isValidDhPub(v_u_619)) then
				local v727 = v_u_615.FireServer
				local v728 = v_u_615
				local v729 = v_u_5.HANDSHAKE
				local v730 = v_u_620
				local v731 = v_u_5.now()
				local v732 = v_u_619
				pcall(v727, v728, v729, v730, v731, 0, v732)
			end
			v693 = v693 + 1
			task.wait(v693 < 5 and 0.8 or 1.5)
		end
	end)
	return true
end
function v6.freecamAllowed() -- name: freecamAllowed
	-- upvalues: (ref) v_u_628
	return v_u_628
end
function v6.onScreen(p733) -- name: onScreen
	-- upvalues: (ref) v_u_626
	v_u_626 = p733
end
function v6.onTrap(p734) -- name: onTrap
	-- upvalues: (ref) v_u_627
	v_u_627 = p734
end
function v6.config(p735) -- name: config
	-- upvalues: (ref) v_u_617
	local v736 = os.clock() + (p735 or 60)
	while not v_u_617 and os.clock() < v736 do
		task.wait(0.25)
	end
	return v_u_617
end
function v6.report(p737, p738, p739, p740) -- name: report
	-- upvalues: (copy) v_u_5, (ref) v_u_615, (ref) v_u_616, (copy) v_u_643, (copy) v_u_625, (copy) v_u_624
	if type(p737) == "number" and p737 == p737 then
		local v741 = type(p738) == "number" and (p738 == p738 and math.abs(p738) ~= (1 / 0)) and (math.floor(p738) or 0) or 0
		if type(p739) == "string" and p739 ~= "" then
			if #p739 > v_u_5.EXTRA_MAX then
				local v742 = v_u_5.EXTRA_MAX
				p739 = string.sub(p739, 1, v742)
			end
		else
			p739 = nil
		end
		if p737 == v_u_5.CODES.HB then
			if v_u_615 and v_u_616 then
				v_u_643(p737, v741)
			end
			return
		else
			local v743 = p740 or (p739 and p737 .. ":" .. v741 .. ":" .. p739 or p737 * 65536 + v741)
			if v_u_625[v743] then
				return
			else
				v_u_625[v743] = true
				if v_u_615 then
					if v_u_616 then
						v_u_643(p737, v741, p739)
					elseif #v_u_624 < 64 then
						local v744 = v_u_624
						table.insert(v744, { p737, v741, p739 })
					end
				else
					return
				end
			end
		end
	else
		return
	end
end
function v6.heartbeat(p745) -- name: heartbeat
	-- upvalues: (ref) v_u_615, (ref) v_u_616, (copy) v_u_5, (ref) v_u_621, (copy) v_u_643, (ref) v_u_650
	if v_u_615 and v_u_616 then
		local v746 = type(p745) == "number" and p745 == p745 and (math.abs(p745) ~= (1 / 0) and math.floor(p745) or 0) or 0
		local v747 = v_u_5.mix(v_u_621, v_u_5.SALT.HB, v_u_616.chal) % 65536
		local v748 = v_u_650
		v_u_643(v_u_5.CODES.HB, v747 * 65536 + v746 % 65536, string.pack("<I2", (math.clamp(v748, 0, 999))))
	end
end
function v6.probe(p749) -- name: probe
	-- upvalues: (ref) v_u_615, (copy) v_u_5
	if not (v_u_615 and v_u_615.Parent) then
		return false
	end
	local v750 = v_u_615.FireServer
	local v751 = v_u_615
	local v752 = v_u_5.PROBE
	return pcall(v750, v751, v752, 0, 0, 0, p749)
end
return table.freeze(v6)