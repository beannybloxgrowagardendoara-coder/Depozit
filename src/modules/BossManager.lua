-- BossManager.lua - Gestionare Bosses
local BossManager = {}

local BOSSES = {
	{
		id = "easy_boss",
		name = "Easy Boss",
		difficultyLevel = 1,
		hp = 100,
		damage = 5,
		rewards = { coins = 500, xp = 200 },
		dropRate = 0.3
	},
	{
		id = "medium_boss",
		name = "Medium Boss",
		difficultyLevel = 2,
		hp = 300,
		damage = 15,
		rewards = { coins = 1500, xp = 500, cash = 100 },
		dropRate = 0.25
	},
	{
		id = "hard_boss",
		name = "Hard Boss",
		difficultyLevel = 3,
		hp = 700,
		damage = 30,
		rewards = { coins = 3000, xp = 1000, cash = 300 },
		dropRate = 0.2
	},
	{
		id = "nightmare_boss",
		name = "Nightmare Boss",
		difficultyLevel = 4,
		hp = 1500,
		damage = 60,
		rewards = { coins = 7000, xp = 2500, cash = 700, godCoins = 5 },
		dropRate = 0.15
	},
	{
		id = "impossible_boss",
		name = "Impossible Boss",
		difficultyLevel = 5,
		hp = 3000,
		damage = 100,
		rewards = { coins = 15000, xp = 5000, cash = 1500, godCoins = 15 },
		dropRate = 0.1
	},
	{
		id = "god_boss",
		name = "God Boss",
		difficultyLevel = 6,
		hp = 7000,
		damage = 200,
		rewards = { coins = 30000, xp = 10000, cash = 3000, godCoins = 50, godPoints = 10 },
		dropRate = 0.08
	},
	{
		id = "omega_boss",
		name = "Omega Boss",
		difficultyLevel = 7,
		hp = 15000,
		damage = 300,
		rewards = { coins = 60000, xp = 20000, cash = 6000, godCoins = 100, godPoints = 25 },
		dropRate = 0.05
	},
	{
		id = "infinity_boss",
		name = "Infinity Boss",
		difficultyLevel = 8,
		hp = 30000,
		damage = 500,
		rewards = { coins = 100000, xp = 50000, cash = 10000, godCoins = 200, godPoints = 50 },
		dropRate = 0.02
	}
}

function BossManager:GetBosses()
	return BOSSES
end

function BossManager:GetBossById(bossId)
	for _, boss in ipairs(BOSSES) do
		if boss.id == bossId then
			return boss
		end
	end
	return nil
end

function BossManager:GetBossByDifficulty(level)
	for _, boss in ipairs(BOSSES) do
		if boss.difficultyLevel == level then
			return boss
		end
	end
	return nil
end

return BossManager