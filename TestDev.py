local seat = script.Parent

-- Max speed settings
seat.MaxSpeed = 60
seat.Torque = 5000

seat:GetPropertyChangedSignal("Throttle"):Connect(function()
	-- Throttle: -1 (backward), 0 (stop), 1 (forward)
	print("Throttle:", seat.Throttle)
end)

seat:GetPropertyChangedSignal("Steer"):Connect(function()
	-- Steer: -1 (left), 0 (straight), 1 (right)
	print("Steer:", seat.Steer)
end)