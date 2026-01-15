-- LocalScript inside ResetButton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local resetEvent = ReplicatedStorage:WaitForChild("ResetCarEvent")

script.Parent.MouseButton1Click:Connect(function()
	resetEvent:FireServer()
end)
