function love.draw()
	-- Draw player hand
	for i, value in ipairs(playerHand) do
		love.graphics.print(value, (i * 20), 20)
	end

	-- Draw total damage
	love.graphics.print(damage, 20, 40)

	-- Draw sum of next two cards
	local sum = deck[1] + deck[2]
	love.graphics.print(sum, 20, 60)
end

function love.load()
	-- Initialize deck
	deck = {}

	for value = 1, 12 do
		for i = 1, value do
			table.insert(deck, value)
		end
	end

	for i = #deck, 2, -1 do
	    local j = love.math.random(i)
	    deck[i], deck[j] = deck[j], deck[i]
	end

	-- State
	duplicateDrawn = false
	damage = 0

	-- Player hand
	playerHand = {}
	function takeCard()
		local card = table.remove(deck, 1)

		if hasValue(playerHand, card) then
			duplicateDrawn = true
		end

		table.insert(playerHand, card)
	end
end

function hasValue(hand, value)
	for _, v in ipairs(hand) do
		if v == value then
			return true
		end
	end
	return false
end

function love.keypressed(key)
	if key == 't' and not duplicateDrawn then
		takeCard()
	elseif key == 'a' and not duplicateDrawn then
		-- Attack, add total points to damage counter
		for _, v in ipairs(playerHand) do
			damage = damage + v
		end

		-- Clear player hand
		playerHand = {}
	elseif key == 'r' and duplicateDrawn then
		-- Reset, player has busted
		playerHand = {}
		duplicateDrawn = false
	end
end