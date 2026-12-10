--BOOIIII THIS IS SO TUFF FLIPPY SKIBIDI AURA (SIGMA SPY)
-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-12 04:16:01
-- Luau version 6, Types version 3
-- Time taken: 0.003777 seconds

local module_upvr = {}
local RunService_upvr = game:GetService("RunService")
if RunService_upvr:IsServer() then
    local RemoteEvent = Instance.new("RemoteEvent")
    RemoteEvent.Name = "Notify"
    RemoteEvent.Parent = game.ReplicatedStorage:WaitForChild("Events"):WaitForChild("Remote")
elseif RunService_upvr:IsClient() then
    local BindableEvent_upvw = Instance.new("BindableEvent")
    BindableEvent_upvw.Name = "Notify"
    BindableEvent_upvw.Parent = game.ReplicatedStorage:WaitForChild("Events")
end
local var5_upvw
local var6_upvw
if RunService_upvr:IsClient() then
    local LocalPlayer = game:GetService("Players").LocalPlayer
    var5_upvw = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Notifications"):WaitForChild("Notification")
    var6_upvw = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Notifications"):WaitForChild("UIScale")
end
module_upvr.COLORS = {
    Green = Color3.fromRGB(80, 255, 80);
    Red = Color3.fromRGB(255, 126, 126);
    White = Color3.new(1, 1, 1);
    Yellow = Color3.new(1, 0.835294, 0);
}
local var9_upvw = false
local tbl_2_upvr = {}
local tbl_upvr = {
    Message = "";
    Time = 0;
}
local TweenService_upvr = game:GetService("TweenService")
local TweenInfo_new_result1_upvr_2 = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local TweenInfo_new_result1_upvr = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
local function displayNotification_upvr(arg1, arg2, arg3) -- Line 49, Named "displayNotification"
    --[[ Upvalues[6]:
        [1]: var5_upvw (read and write)
        [2]: var6_upvw (read and write)
        [3]: TweenService_upvr (readonly)
        [4]: TweenInfo_new_result1_upvr_2 (readonly)
        [5]: tbl_2_upvr (readonly)
        [6]: TweenInfo_new_result1_upvr (readonly)
    ]]
    local clone = var5_upvw:Clone()
    clone.Parent = var5_upvw.Parent
    local Shadow = clone:WaitForChild("Shadow")
    local TextLabel = clone:WaitForChild("TextLabel")
    local UIStroke = TextLabel:WaitForChild("UIStroke")
    TextLabel.Text = arg1
    TextLabel.TextColor3 = arg2
    UIStroke.Color = arg2:Lerp(Color3.new(), 0.9)
    local var19 = TextLabel.TextBounds.X / var6_upvw.Scale
    Shadow.Size = UDim2.new(0, var19 + var19 * 0.2, 1, 20)
    Shadow.ImageTransparency = 1
    TextLabel.TextTransparency = 1
    UIStroke.Transparency = 1
    clone.Position = UDim2.new(0.5, 0, 1, 0)
    clone.Visible = true
    TweenService_upvr:Create(clone, TweenInfo_new_result1_upvr_2, {
        Position = var5_upvw.Position;
    }):Play()
    TweenService_upvr:Create(TextLabel, TweenInfo_new_result1_upvr_2, {
        TextTransparency = 0;
    }):Play()
    TweenService_upvr:Create(UIStroke, TweenInfo_new_result1_upvr_2, {
        Transparency = 0;
    }):Play()
    TweenService_upvr:Create(Shadow, TweenInfo_new_result1_upvr_2, {
        ImageTransparency = 0.4;
    }):Play()
    task.wait(0.5)
    repeat
        task.wait(0.1)
    until (arg3 or 4.5) <= 0 + 0.1 and 1 < #tbl_2_upvr
    TweenService_upvr:Create(clone, TweenInfo_new_result1_upvr, {
        Position = UDim2.new(0.5, 0, 1, 0);
    }):Play()
    TweenService_upvr:Create(TextLabel, TweenInfo_new_result1_upvr, {
        TextTransparency = 1;
    }):Play()
    TweenService_upvr:Create(UIStroke, TweenInfo_new_result1_upvr, {
        Transparency = 1;
    }):Play()
    TweenService_upvr:Create(Shadow, TweenInfo_new_result1_upvr, {
        ImageTransparency = 1;
    }):Play()
    task.wait(0.5)
    clone:Destroy()
end
local function checkForNext_upvr() -- Line 85, Named "checkForNext"
    --[[ Upvalues[4]:
        [1]: tbl_2_upvr (readonly)
        [2]: var9_upvw (read and write)
        [3]: displayNotification_upvr (readonly)
        [4]: checkForNext_upvr (readonly)
    ]]
    if next(tbl_2_upvr) then
        var9_upvw = true
    else
        var9_upvw = false
        return
    end
    displayNotification_upvr(tbl_2_upvr[1].Message, tbl_2_upvr[1].Color, tbl_2_upvr[1].Duration)
    table.remove(tbl_2_upvr, 1)
    checkForNext_upvr()
end
local function sendNotification_upvr(arg1, arg2, arg3) -- Line 98, Named "sendNotification"
    --[[ Upvalues[5]:
        [1]: tbl_upvr (readonly)
        [2]: tbl_2_upvr (readonly)
        [3]: module_upvr (readonly)
        [4]: var9_upvw (read and write)
        [5]: checkForNext_upvr (readonly)
    ]]
    if tbl_upvr.Message == arg1 and tick() < tbl_upvr.Time + 1 then
    else
        tbl_upvr.Message = arg1
        tbl_upvr.Time = tick()
        local var28
        if var28 < 5 then
            local function INLINED() -- Internal function, doesn't exist in bytecode
                var28 = arg2
                return var28
            end
            if arg2 == nil or not INLINED() then
                var28 = module_upvr.COLORS.White
            end
            local tbl = {}
            tbl.Message = arg1
            tbl.Color = var28
            tbl.Duration = arg3
            var28 = table.insert
            var28(tbl_2_upvr, tbl)
            var28 = var9_upvw
            if not var28 then
                var28 = checkForNext_upvr
                var28()
            end
        end
    end
end
local Notify_upvw = game.ReplicatedStorage:WaitForChild("Events"):WaitForChild("Remote"):WaitForChild("Notify")
function module_upvr.SendNotification(arg1, arg2, arg3, arg4, arg5) -- Line 115
    --[[ Upvalues[3]:
        [1]: RunService_upvr (readonly)
        [2]: Notify_upvw (read and write)
        [3]: BindableEvent_upvw (read and write)
    ]]
    if RunService_upvr:IsServer() then
        Notify_upvw:FireClient(arg2, arg3, arg4, arg5)
    elseif RunService_upvr:IsClient() then
        BindableEvent_upvw:Fire(arg3, arg4, arg5)
    end
end
if RunService_upvr:IsClient() then
    Notify_upvw.OnClientEvent:Connect(function(arg1, arg2, arg3) -- Line 125
        --[[ Upvalues[1]:
            [1]: sendNotification_upvr (readonly)
        ]]
        sendNotification_upvr(arg1, arg2, arg3)
    end)
    BindableEvent_upvw.Event:Connect(function(arg1, arg2, arg3) -- Line 128
        --[[ Upvalues[1]:
            [1]: sendNotification_upvr (readonly)
        ]]
        sendNotification_upvr(arg1, arg2, arg3)
    end)
end
return module_upvr
