local checkpoints = workspace.Checkpoints:GetChildren()
local lapsRequired = 3

game.Players.PlayerAdded:Connect(function(player)
	player:SetAttribute("Lap", 1)
	player:SetAttribute("Checkpoint", 1)
end)

for i, checkpoint in ipairs(checkpoints) do
	checkpoint.Touched:Connect(function(hit)
		local humanoid = hit.Parent:FindFirstChild("Humanoid")
		if not humanoid then return end
		
		local player = game.Players:GetPlayerFromCharacter(hit.Parent)
		if not player then return end
		
	 local expected = player:GetAttribute("Checkpoint")
		if i == expected then
			if i == #checkpoints then
				player:SetAttribute("Checkpoint", 1)
				player:SetAttribute("Lap", player:GetAttribute("Lap") + 1)
				print(player.Name, "Lap:", player:GetAttribute("Lap"))
			else
				player:SetAttribute("Checkpoint", i+1)
			end
		end
	end)
end
