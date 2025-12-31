local Deck = require("deck")
local Hand = require("hand")

PLAYING     = "playing"
PLAYER_WON  = "win"
PLAYER_LOST = "lose"

function love.draw()
	love.graphics.setBackgroundColor(0.5, 0.5, 0.5)

	-- Draw player hand
	for i, value in ipairs(playerHand) do
		love.graphics.draw(cardImages[value], ((i - 1) * 80), 450, 0, 7, 7)
	end

	-- Draw next card
	if #deck >= 1 then
		love.graphics.draw(cardImages[deck[1]], 10, 300, 0, 7, 7)
	else
		state = PLAYER_LOST
	end

	-- Time left
	love.graphics.print(
		string.format('Time: %.1f', timeLeft),
		20, 100
	)

	-- Enemy health
	drawHealthBar(10, 10, 780, 20, enemyHealth, 400)

	-- Player health
	drawHealthBar(10, 570, 780, 20, playerHealth, 40)

	-- Game result
	if state == PLAYER_LOST then
		love.graphics.printf(
			"Lost!",
			0,
			love.graphics.getHeight() / 2 - 10,
			love.graphics.getWidth(),
			"center"
		)
	elseif state == PLAYER_WON then
		love.graphics.printf(
			"Won!",
			0,
			love.graphics.getHeight() / 2 - 10,
			love.graphics.getWidth(),
			"center"
		)
	end
end

function love.load()
	-- State
	resetGame()

	-- Sprites
	cardImages = {}
	love.graphics.setDefaultFilter('nearest', 'nearest')
	for i = 1, 12 do
		cardImages[i] = love.graphics.newImage('images/card-'..i..'.png')
	end
end

function love.update(dt)
	if state == PLAYER_LOST or state == PLAYER_WON then
		return
	end

	if enemyHealth <= 0 then
		state = PLAYER_WON
	end

	if timeLeft > 0 then
		timeLeft = timeLeft - dt

		if timeLeft <= 0 then
			resetTime()
			playerHand = {}
			playerHealth = playerHealth - deck[1]
			table.remove(deck, 1)
		end
	end

	if playerHealth <= 0 then
		state = PLAYER_LOST
	end
end

function love.keypressed(key, scancode, isrepeat)
	if key == 'r' and love.keyboard.isDown('lshift', 'rshift') then
		-- Hard reset
		resetGame()
	end

	if state == PLAYER_LOST or state == PLAYER_WON then
		return
	end

	-- Draw
	if key == 't' and not Hand.hasDuplicate(playerHand) then
		table.insert(playerHand, Deck.draw(deck))
		resetTime()

	-- Attack
	elseif key == 'a' and not Hand.hasDuplicate(playerHand) and #playerHand > 1 then
		local damage = 0
		damage = Hand.totalSum(playerHand)

		-- Add 15 for bonus damage
		if #playerHand >= 7 then
			damage = damage + 15
		end

		enemyHealth = enemyHealth - damage

		-- Clear player hand
		playerHand = {}
		resetTime()

	-- Reset
	elseif key == 'r' and Hand.hasDuplicate(playerHand) then
		-- Reset, player has busted
		playerHand = {}
		resetTime()
		state = PLAYING

		-- Player takes damage, top card is removed
		playerHealth = playerHealth - deck[1]
		table.remove(deck, 1)
	end
end

function drawHealthBar(x, y, width, height, current, max)
	local ratio = math.max(0, math.min(1, current / max))

	-- Background
	love.graphics.setColor(0.3, 0.3, 0.3)
	love.graphics.rectangle('fill', x, y, width, height)

	-- Health
	love.graphics.setColor(1, 0, 0)
	love.graphics.rectangle('fill', x, y, width * ratio, height)
	love.graphics.setColor(0, 0, 0)
	love.graphics.print(current..' / '..max, x + (width / 2), y)

	-- Border
	love.graphics.setColor(1, 1, 1)
	love.graphics.rectangle('line', x, y, width, height)
end

function resetGame()
	state = PLAYING
	playerHealth = 40
	enemyHealth = 400
	maxAttacksInARow = 3

	deck = Deck.new()
	playerHand = {}

	function resetTime()
		timeLeft = 1.0
	end

	resetTime()
end