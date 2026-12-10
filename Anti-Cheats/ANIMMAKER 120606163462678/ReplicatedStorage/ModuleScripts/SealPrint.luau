-- Path: ReplicatedStorage.Game.Codec.SealPrint
return table.freeze({
	["Eligible"] = function(p1) -- name: Eligible
		local v2 = p1:IsA("BasePart") and (p1.Anchored and p1.CanCollide)
		if v2 then
			v2 = p1.Transparency == 0
		end
		return v2
	end,
	["Of"] = function(p3) -- name: Of
		local v4 = p3.Size
		return string.format("%d|%.2f|%.2f,%.2f,%.2f", p3.CanCollide and 1 or 0, p3.Transparency, v4.X, v4.Y, v4.Z)
	end
})