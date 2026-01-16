local seat = script.Parent
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local drifting = false
local driftForce = 0
local maxDriftForce = 120
local driftIncrease = 200
local driftDecay = 300

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.LeftShift then
		drifting = true
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.LeftShift then
		drifting = false
	end
end)

RunService.RenderStepped:Connect(function(dt)
	if not seat.Occupant then return end

	local char = seat.Occupant.Parent
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local steer = seat.Steer
	local forward = root.CFrame.LookVector
	local right = root.CFrame.RightVector

	if drifting then
		driftForce = math.clamp(
			driftForce + driftIncrease * dt,
			0,
			maxDriftForce
		)
	else
		driftForce = math.clamp(
			driftForce - driftDecay * dt,
			0,
			maxDriftForce
		)
	end

	if driftForce > 0 then
		root.Velocity += right * steer * driftForce * dt
	end
end)