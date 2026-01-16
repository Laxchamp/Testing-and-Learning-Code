local ReplicatedStorage = game:GetService("ReplicatedStorage")
local event = ReplicatedStorage:WaitForChild("RaceCountdown")

local label = script.Parent.CountdownLabel

event.OnClientEvent:Connect(function(text)
	label.Text = tostring(text)

	if text == "GO!" then
		wait(1)
		label.Visible = false
	end
end)