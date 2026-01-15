-- ServerScriptService.ResetCarServer

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local resetEvent = Instance.new("RemoteEvent")
resetEvent.Name = "ResetCarEvent"
resetEvent.Parent = ReplicatedStorage

local carSpawn = workspace:WaitForChild("CarSpawn") 
-- Make a Part named "CarSpawn" where cars reset

resetEvent.OnServerEvent:Connect(function(player)
	local character = player.Character
	if not character then return end
	
	-- Find the car the player is sitting in
	local humanoid = character:FindFirstChild("Humanoid")
	if not humanoid then return end
	
	local seat = humanoid.SeatPart
	if not seat then return end
	
	local car = seat:FindFirstAncestorOfClass("Model")
	if not car then return end
	
	-- Move car to spawn
	car:PivotTo(carSpawn.CFrame + Vector3.new(0,3,0))
	
	-- Stop existing motion
	for _, part in ipairs(car:GetDescendants()) do
		if part:IsA("BasePart") then
			part.AssemblyLinearVelocity = Vector3.zero
			part.AssemblyAngularVelocity = Vector3.zero
		end
	end
end)
