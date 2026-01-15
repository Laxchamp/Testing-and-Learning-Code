seat:GetPropertyChangedSignal("Occupant"):Connect(function()
	if seat.Occupant then
		print("Player sat down")
	else
		print("Seat empty")
	end
end)
