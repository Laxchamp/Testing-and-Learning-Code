local startTime = tick()

while true do
	task.wait(1)
	local elapsed = math.floor(tick() - startTime)
	print("Race Time:", elapsed, "seconds")
end