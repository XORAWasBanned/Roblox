-- Path: Players.TheRealX_ORA.PlayerScripts.AttachStepClient
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("Stats")
local v_u_4 = game:GetService("GuiService")
local v_u_5 = game:GetService("StarterGui")
local v6 = v2:WaitForChild("Game"):WaitForChild("Client"):WaitForChild("Runtime")
local v7 = require(v6:WaitForChild("AttachStep"))
local v8 = require(v6:WaitForChild("AttachNoise"))
local v9 = {
	["AttachStep"] = {
		["Up"] = nil,
		["Down"] = nil,
		["After"] = nil,
		["Quiet"] = 3,
		["Start"] = 1,
		["Busy"] = 60,
		["Big"] = 500,
		["Hold"] = 5,
		["Snap"] = 0.3,
		["FlickNear"] = 1.5,
		["Up"] = { 12, 16 },
		["Down"] = { 3, 5 },
		["After"] = { 2, 6 }
	}
}
local v17 = v7.new({
	["shared"] = v9,
	["total"] = function() -- name: total
		-- upvalues: (copy) v_u_3
		return v_u_3.InstanceCount
	end,
	["seen"] = function() -- name: seen
		return #game:GetDescendants()
	end,
	["added"] = game.DescendantAdded,
	["removing"] = game.DescendantRemoving,
	["clock"] = os.clock,
	["spawn"] = task.spawn,
	["wait"] = task.wait,
	["paused"] = function() -- name: paused
		-- upvalues: (copy) v_u_5, (copy) v_u_4
		local function v10()
			-- upvalues: (ref) v_u_5
			return v_u_5:GetCore("DevConsoleVisible")
		end
		local v11, v12 = pcall(v10)
		local function v13()
			-- upvalues: (ref) v_u_4
			return v_u_4:GetEmotesMenuOpen()
		end
		local v14, v15 = pcall(v13)
		local v16 = v_u_4.MenuIsOpen
		if v16 then
			v11 = v16
		elseif v14 and v15 == true then
			v11 = true
		elseif v11 then
			v11 = v12 == true
		end
		return v11
	end,
	["noise"] = { v1.PlayerAdded, v1.PlayerRemoving, game:GetService("TextChatService").MessageReceived }
})
v8.new({
	["poke"] = v17.Poke,
	["flick"] = v17.Flick,
	["snap"] = v9.AttachStep.Snap,
	["clock"] = os.clock,
	["players"] = v1,
	["input"] = game:GetService("UserInputService"),
	["market"] = game:GetService("MarketplaceService"),
	["gui"] = v_u_4,
	["world"] = workspace,
	["me"] = v1.LocalPlayer
})
local v_u_18 = v2:WaitForChild("ExecGuardReport", 30)
local v_u_19 = v2:FindFirstChild("ExecGuardTrace")
repeat
	task.wait(1)
	local v20, v_u_21 = v17.Check()
until v20
local v22
if v_u_19 then
	pcall(function()
		-- upvalues: (copy) v_u_19, (copy) v_u_21
		local v23 = v_u_21
		v_u_19:FireServer("AttachStep " .. tostring(v23))
	end)
	v22 = 0
else
	v22 = 0
end
while true do
	local v_u_24 = v22 + 1
	local function v25()
		-- upvalues: (copy) v_u_18, (copy) v_u_21, (ref) v_u_24
		if v_u_18 then
			v_u_18:FireServer((("v2 AttachStep: %* (send %*)"):format(v_u_21, v_u_24)))
		end
	end
	pcall(v25)
	task.wait(2)
	v22 = v_u_24
end