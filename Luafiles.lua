
local startTime = tick()

while true do
	task.wait(1)
	local elapsed = math.floor(tick() - startTime)
	print("Race Time:", elapsed, "seconds")
end

-- LocalScript inside ResetButton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local resetEvent = ReplicatedStorage:WaitForChild("ResetCarEvent")

script.Parent.MouseButton1Click:Connect(function()
	resetEvent:FireServer()
end)
