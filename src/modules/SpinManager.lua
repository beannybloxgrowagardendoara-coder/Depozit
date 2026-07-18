-- SpinManager.lua - Gestionare Spin Wheel
local SpinManager = {}

local SPIN_COSTS = {
	standard = { points = 100, cash = 50 },
	vip = { points = 50, cash = 25 },
	vipPlus = { points = 0, cash = 0 }
}

local SPIN_REWARDS = {
	-- Format: { name, probability (0-1), reward_type, value }
	{ name = "Points +50", probability = 0.25, type = "points", value = 50 },
	{ name = "Points +100", probability = 0.15, type = "points", value = 100 },
	{ name = "Cash +100", probability = 0.20, type = "cash", value = 100 },
	{ name = "Cash +250", probability = 0.15, type = "cash", value = 250 },
	{ name = "Speed +1", probability = 0.10, type = "speed", value = 1 },
	{ name = "Rebirth +1", probability = 0.08, type = "rebirth", value = 1 },
	{ name = "VIP 3 Days", probability = 0.04, type = "vip", value = 3 },
	{ name = "VIP+ 1 Day", probability = 0.01, type = "vipPlus", value = 1 },
	{ name = "Pet - Common", probability = 0.02, type = "pet", rarity = "common" }
}

function SpinManager:GetSpinCost(playerData)
	if playerData.vipPlus then
		return SPIN_COSTS.vipPlus
	elseif playerData.vip then
		return SPIN_COSTS.vip
	else
		return SPIN_COSTS.standard
	end
end

function SpinManager:CanSpin(playerData)
	local cost = SpinManager:GetSpinCost(playerData)
	return playerData.xp >= cost.points and playerData.cash >= cost.cash
end

function SpinManager:Spin(playerData)
	local cost = SpinManager:GetSpinCost(playerData)
	
	if not SpinManager:CanSpin(playerData) then
		return nil, "Insufficient resources"
	end
	
	-- Deduct cost
	playerData.xp = playerData.xp - cost.points
	playerData.cash = playerData.cash - cost.cash
	
	-- Calculate reward
	local rand = math.random()
	local cumulative = 0
	
	for _, reward in ipairs(SPIN_REWARDS) do
		cumulative = cumulative + reward.probability
		if rand <= cumulative then
			return reward
		end
	end
	
	return SPIN_REWARDS[1] -- Fallback
end

function SpinManager:ApplyReward(playerData, reward)
	if reward.type == "points" then
		playerData.xp = playerData.xp + reward.value
	elseif reward.type == "cash" then
		playerData.cash = playerData.cash + reward.value
	elseif reward.type == "speed" then
		playerData.stats = playerData.stats or {}
		playerData.stats.speed = (playerData.stats.speed or 0) + reward.value
	elseif reward.type == "rebirth" then
		playerData.reb = playerData.reb + reward.value
	elseif reward.type == "vip" then
		playerData.vip = true
	elseif reward.type == "vipPlus" then
		playerData.vipPlus = true
	elseif reward.type == "pet" then
		local petId = "pet_"..tostring(math.random(1000000))
		playerData.pets = playerData.pets or {}
		table.insert(playerData.pets, { id = petId, rarity = reward.rarity })
	end
end

return SpinManager