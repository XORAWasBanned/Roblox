-- Path: StarterPlayer.StarterPlayerScripts.RedFoxSplashGui
-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

if LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("RedFoxSplash") then
    LocalPlayer.PlayerGui.RedFoxSplash:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")

ScreenGui.Name = "RedFoxSplash"
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")

Frame.Size = UDim2.new(1, 0, 1, 0)
Frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
Frame.BackgroundTransparency = 0
Frame.Parent = ScreenGui

local ImageLabel = Instance.new("ImageLabel")

ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
ImageLabel.Position = UDim2.new(0.5, 0, 0.35, 0)
ImageLabel.Size = UDim2.new(0, 150, 0, 150)
ImageLabel.BackgroundTransparency = 1
ImageLabel.Image = "rbxassetid://105607016858940"
ImageLabel.ImageColor3 = Color3.fromRGB(255, 255, 255)
ImageLabel.ImageTransparency = 1
ImageLabel.Parent = Frame

local TextLabel = Instance.new("TextLabel")

TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
TextLabel.Position = UDim2.new(0.5, 0, 0.58, 0)
TextLabel.Size = UDim2.new(0.8, 0, 0.12, 0)
TextLabel.BackgroundTransparency = 1
TextLabel.TextScaled = true
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
TextLabel.TextStrokeTransparency = 0.5
TextLabel.Text = "Protected by RedFox Anti-Cheat"
TextLabel.TextTransparency = 1
TextLabel.Parent = Frame

local TextLabel2 = Instance.new("TextLabel")

TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
TextLabel2.Position = UDim2.new(0.5, 0, 0.68, 0)
TextLabel2.Size = UDim2.new(0.6, 0, 0.08, 0)
TextLabel2.BackgroundTransparency = 1
TextLabel2.Font = Enum.Font.Gotham
TextLabel2.TextScaled = true
TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel2.TextTransparency = 0.15
TextLabel2.Text = "System integrity check in progress..."
TextLabel2.Parent = Frame

local v1 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

TweenService:Create(Frame, v1, {
    BackgroundTransparency = 0.1
}):Play()
TweenService:Create(ImageLabel, v1, {
    ImageTransparency = 0
}):Play()
TweenService:Create(TextLabel, v1, {
    TextTransparency = 0
}):Play()
task.wait(3)
TextLabel2.Text = "Integrity check complete!"
task.wait(4)
TweenService:Create(Frame, v1, {
    BackgroundTransparency = 1
}):Play()
TweenService:Create(TextLabel, v1, {
    TextTransparency = 1
}):Play()
TweenService:Create(TextLabel2, v1, {
    TextTransparency = 1
}):Play()
TweenService:Create(ImageLabel, v1, {
    ImageTransparency = 1
}):Play()
task.wait(1)
ScreenGui:Destroy()
warn("Protected By RedFox Anti-Cheat")
