-- Path: Players.TheRealX_ORA.PlayerScripts.WeaponTuningUser
local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Game"):WaitForChild("Config"):WaitForChild("WeaponTuning"))
while true do
	v1.Get("Rifle")
	v1.GetRecoil("Pistol")
	task.wait(2)
end