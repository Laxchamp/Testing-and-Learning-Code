local timerLabel = script.Parent
local timeLeft = 60

while timeLeft >= 0 do
    local minutes = math.floor(timeLeft / 60)
    local seconds = timeLeft % 60

    timerLabel.Text = string.format("%02d:%02d", minutes, seconds)

    task.wait(1)
    timeLeft = timeLeft - 1
end

timerLabel.Text = "TIME UP!"
