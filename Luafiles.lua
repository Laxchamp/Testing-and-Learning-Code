local seat = script.Parent
local driftFactor = 0.85

game:GetService("RunService").Heartbeat:Connect(function()
	local vel = seat.AssemblyLinearVelocity
	local forward = seat.CFrame.LookVector
	local right = seat.CFrame.RightVector
	
	local forwardVel = forward * vel:Dot(forward)
	local sideVel = right * vel:Dot(right) * driftFactor
	
	seat.AssemblyLinearVelocity = forwardVel + sideVel
end)

