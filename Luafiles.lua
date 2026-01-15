local seat = script.Parent
seat.MaxSpeed = 150
seat.Torque = 8000

local currentSpeed = 0
local accelRate = 2

game:GetService("RunService").Heartbeat:Connect(function()
	if seat.Throttle > 0 then
		currentSpeed = math.clamp(currentSpeed + accelRate, 0, seat.MaxSpeed)
	elseif seat.Throttle < 0 then
		currentSpeed = math.clamp(currentSpeed - accelRate, -30, 0)
	else
		currentSpeed = math.clamp(currentSpeed - accelRate*2, 0, seat.MaxSpeed)
	end
	
	seat.AssemblyLinearVelocity = seat.CFrame.LookVector * currentSpeed
end)

