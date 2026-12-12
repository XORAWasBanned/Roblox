-- Path: ReplicatedStorage.Arsenal.Config.LethalCamNames
local v1 = table.freeze
local v2 = {
	["Framework"] = "LethalCamFramework",
	["License"] = "APIFrameworkLicense",
	["Weapons"] = nil,
	["Hud"] = nil,
	["Slots"] = nil,
	["Attributes"] = nil,
	["RagdollCollider"] = "ColliderPart",
	["CollisionGroups"] = nil,
	["Stances"] = nil,
	["HeldModel"] = "ServerWeaponCursor",
	["RootPart"] = "WeaponRootPart",
	["GunMotor"] = "Weapon",
	["GunBaseC0"] = "LethalCamBaseC0",
	["PlayerHud"] = "PlayerHud",
	["CameraOff"] = "CameraOff",
	["DeadScreenKey"] = "DeadAttribute",
	["GunHud"] = "GunHud",
	["Crosshair"] = nil,
	["AimSignal"] = "AimUpdated",
	["WeaponFired"] = "WeaponFired",
	["DamageTaken"] = "DamageTaken",
	["Cartridges"] = "LethalCamCartridges",
	["GamepadInput"] = nil,
	["MobileInput"] = nil,
	["ShotEffect"] = nil,
	["Sounds"] = nil,
	["Supports"] = "Supports",
	["Muzzle"] = "Muzzle",
	["BloodEffect"] = nil,
	["BloodArgs"] = nil,
	["BloodWound"] = "WeaponBloodWound",
	["BloodFolders"] = nil,
	["Weapons"] = table.freeze({ "DeveloperContent", "Weapons" }),
	["Hud"] = table.freeze({ "DeveloperContent", "Hud" }),
	["Slots"] = table.freeze({ "One", "Two" }),
	["Attributes"] = table.freeze({
		["Dead"] = "CombatDead",
		["EquippedWeapon"] = "EquippedWeapon",
		["WeaponId"] = "WeaponId",
		["MovementStance"] = "MovementStance",
		["IsRunning"] = "IsRunning",
		["Ragdolled"] = "Ragdolled",
		["RespawnAt"] = "CombatRespawnAt",
		["AmmoCurrent"] = "AmmoCurrent"
	}),
	["CollisionGroups"] = table.freeze({
		["Players"] = "Players",
		["Uncollidable"] = "Uncollidable"
	}),
	["Stances"] = table.freeze({
		["Standing"] = "Standing",
		["Crouch"] = "Crouch",
		["Prone"] = "Prone"
	}),
	["Crosshair"] = table.freeze({
		["Gui"] = "GunHud",
		["Frames"] = nil,
		["Frames"] = table.freeze({ "MainCrossHair", "CornerInside" })
	}),
	["GamepadInput"] = table.freeze({
		"WeaponFramework",
		"Client",
		"Controllers",
		"GamepadInput"
	}),
	["MobileInput"] = table.freeze({
		"WeaponFramework",
		"Client",
		"Controllers",
		"MobileInput"
	}),
	["ShotEffect"] = table.freeze({ "WeaponSystem", "Remotes", "ShotEffect" }),
	["Sounds"] = table.freeze({ "Shared", "Sounds" }),
	["BloodEffect"] = table.freeze({ "WeaponSystem", "Remotes", "BloodEffect" }),
	["BloodArgs"] = table.freeze({
		["Effect"] = 1,
		["Point"] = 2,
		["Direction"] = 3,
		["Part"] = 4,
		["Heavy"] = 5,
		["Seed"] = 6
	}),
	["BloodFolders"] = table.freeze({
		["Effects"] = "LethalCamLocalBloodEffects",
		["Surfaces"] = "LethalCamLocalBloodSurfaces"
	})
}
return v1(v2)