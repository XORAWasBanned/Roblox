-- Path: StarterPlayer.PlayerModule.PlayerModuleInternal
local v_u_1 = game:GetService("RunService")
local v2 = require(script.Parent:WaitForChild("CommonUtils"))
require(script.Parent.Types)
local v_u_3 = v2.get("CharacterUtil")
local v_u_4 = v2.get("ConnectionUtil")
local v_u_5 = v2.get("EventBus")
local v_u_6 = require(script.Parent)
local v_u_7 = require(script.Parent:WaitForChild("CameraModule"))
local v_u_8 = require(script.Parent:WaitForChild("ControlModule"))
local v_u_9 = require(script.Parent:WaitForChild("ServerAuthority"))
local v_u_10 = {}
v_u_10.__index = v_u_10
function v_u_10.new() -- name: new
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_5, (copy) v_u_10
	local v11 = {}
	local v12 = {
		["playerModule"] = nil,
		["controlModule"] = nil,
		["player"] = nil,
		["character"] = nil,
		["connectionUtil"] = nil,
		["eventBus"] = nil,
		["isServerAuthority"] = false,
		["playerModule"] = v_u_6,
		["controlModule"] = {
			["isJumping"] = false,
			["moveVector"] = nil,
			["worldMoveVector"] = nil,
			["actions"] = nil,
			["moveVector"] = Vector2.new(),
			["worldMoveVector"] = Vector3.new(),
			["actions"] = {}
		},
		["connectionUtil"] = v_u_4.new(),
		["eventBus"] = v_u_5.new()
	}
	v11.data = v12
	local v13 = v_u_10
	return setmetatable(v11, v13)
end
function v_u_10.start(p_u_14) -- name: start
	-- upvalues: (copy) v_u_3, (copy) v_u_9, (copy) v_u_8, (copy) v_u_1, (copy) v_u_7
	p_u_14.data.connectionUtil:trackConnection("ONLOCALPLAYER", v_u_3.onLocalPlayer(function(p15)
		-- upvalues: (copy) p_u_14, (ref) v_u_9, (ref) v_u_8, (ref) v_u_1, (ref) v_u_3, (ref) v_u_7
		p_u_14.data.player = p15
		v_u_9.initialize(p_u_14.data)
		v_u_8:initialize(p_u_14.data)
		v_u_1:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_INPUT", Enum.RenderPriority.Input.Value, function(p16)
			-- upvalues: (ref) p_u_14, (ref) v_u_3, (ref) v_u_8
			p_u_14.data.character = v_u_3.getCharacter()
			if p_u_14.data.character then
				v_u_8:Update(p_u_14.data, p16)
			end
		end)
		p_u_14.data.connectionUtil:trackBoundFunction("PLAYERMODULE_RENDERSTEPPED_INPUT", function()
			-- upvalues: (ref) v_u_1
			v_u_1:UnbindFromRenderStep("PLAYERMODULE_RENDERSTEPPED_INPUT")
		end)
		v_u_1:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_CAMERA", Enum.RenderPriority.Camera.Value, function(p17)
			-- upvalues: (ref) v_u_7, (ref) p_u_14
			v_u_7:Update(p_u_14.data, p17)
		end)
		p_u_14.data.connectionUtil:trackBoundFunction("PLAYERMODULE_RENDERSTEPPED_CAMERA", function()
			-- upvalues: (ref) v_u_1
			v_u_1:UnbindFromRenderStep("PLAYERMODULE_RENDERSTEPPED_CAMERA")
		end)
	end))
end
function v_u_10.stop(p18) -- name: stop
	p18.data.connectionUtil:disconnectAll()
end
return v_u_10