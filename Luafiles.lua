local Players = game:GetService("Players")
local checkpoints = workspace.Checkpoints:GetChildren()
table.sort(checkpoints, function(a, b)
	return tonumber(a.Name) < tonumber(b.Name)
end)

local lapsRequired = 3
local progress = {}

Players.PlayerAdded:Connect(function(player)
	progress[player] = {
		checkpoint = 1,
		lap = 1
	}
end)

Players.PlayerRemoving:Connect(function(player)
	progress[player] = nil
end)

for i, checkpoint in ipairs(checkpoints) do
	checkpoint.Touched:Connect(function(hit)
		local humanoid = hit.Parent:FindFirstChild("Humanoid")
		if not humanoid then return end

		local player = Players:GetPlayerFromCharacter(hit.Parent)
		if not player then return end

		local data = progress[player]
		if data.checkpoint == i then
			data.checkpoint += 1

			if data.checkpoint > #checkpoints then
				data.checkpoint = 1
				data.lap += 1

				if data.lap > lapsRequired then
					print(player.Name .. " finished the race!")
				end
			end
		end
	end)
end