-- Path: ReplicatedStorage.HDAdminHDClient.StarterKit.HDAdminStartup
-- https://lua.expert

local Main = require(game:GetService("ReplicatedStorage"):WaitForChild("HDAdminSetup", 999)):GetMain(true)
local _ = script.Parent.HDAdminStarterCharacter
local _ = game:GetService("Players").LocalPlayer

Main:Initialize("Client")
Main:GetModule("GUIs"):UpdateFont()
Main:GetModule("PageAbout"):UpdateRankName()
Main:GetModule("PageAbout"):UpdateProfileIcon()
Main:GetModule("PageAbout"):CreateUpdates()
Main:GetModule("PageAbout"):UpdateContributors()
Main:GetModule("PageAbout"):CreateCredits()
Main:GetModule("PageCommands"):CreateCommands()
Main:GetModule("PageCommands"):CreateMorphs()
Main:GetModule("PageCommands"):CreateDetails()
Main:GetModule("PageModeration"):SetupRanks()
