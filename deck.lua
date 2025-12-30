local deck = {}

deck.MIN_VALUE = 1
deck.MAX_VALUE = 12

function deck.new()
	-- Initialize deck
	local d = {}

	for value = deck.MIN_VALUE, deck.MAX_VALUE do
		for i = deck.MIN_VALUE, value do
			table.insert(d, value)
		end
	end

	for i = #d, 2, -1 do
	    local j = love.math.random(i)
	    d[i], d[j] = d[j], d[i]
	end

	return d
end

function deck:draw()
	return table.remove(self, 1)
end

return deck