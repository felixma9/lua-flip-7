local Deck = require("deck")
local Hand = require("hand")

local deck = Deck.new()
local playerHand = {}

function love.draw()
	-- Draw player hand
	for i, value in ipairs(playerHand) do
		love.graphics.print(value, (i * 20), 20)
	end

	-- Draw total damage
	love.graphics.print(damage, 20, 40)

	-- Draw next cards
	if #deck >= 1 then
		local nextCard = deck[1]
		love.graphics.print(nextCard, 20, 60)
	else
		playerLost = true
	end

	-- Time left
	love.graphics.print(
		string.format('Time: %.1f', timeLeft),
		20, 100
	)

	-- Player health
	love.graphics.print('Player Health: '..playerHealth)

	-- Game result
	if playerLost then
		love.graphics.print('Player lost!', 20, 120)
	end
end

function love.load()
	-- State
	damage = 0
	timeLeft = 3.0
	playerHealth = 40
	playerLost = false
end

function love.update(dt)
	if playerLost == true then
		return
	end

	if timeLeft > 0 then
		timeLeft = timeLeft - dt

		if timeLeft <= 0 then
			timeLeft = 3.0
			playerHealth = playerHealth - deck[1]
			table.remove(deck, 1)
		end
	end

	if playerHealth <= 0 then
		playerLost = true
	end
end

function love.keypressed(key)
	if playerLost then
		return
	end

	-- Draw
	if key == 't' and not Hand.hasDuplicate(playerHand) then
		table.insert(playerHand, Deck.draw(deck))
		timeLeft = 3.0

	-- Attack
	elseif key == 'a' and not Hand.hasDuplicate(playerHand) then
		-- Attack, add total points to damage counter
		for _, v in ipairs(playerHand) do
			damage = damage + v
		end

		-- Add 15 for bonus damage
		if #playerHand == 7 then
			damage = damage + 15
		end

		-- Clear player hand
		playerHand = {}
		timeLeft = 3.0

	-- Reset
	elseif key == 'r' and Hand.hasDuplicate(playerHand) then
		-- Reset, player has busted
		playerHand = {}
		timeLeft = 3.0
		playerLost = false

		-- Player takes damage, top card is removed
		playerHealth = playerHealth - deck[1]
		table.remove(deck, 1)
	end
end