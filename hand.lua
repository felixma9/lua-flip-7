local hand = {}

function hand.hasDuplicate(h)
	local seen = {}
	for _, card in ipairs(h) do
		if seen[card] then
			return true
		end
		seen[card] = true
	end
	return false
end

function hand.totalSum(h)
	local sum = 0
	for _, value in ipairs(h) do
		sum = sum + value
	end
	return sum
end

return hand