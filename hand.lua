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

return hand