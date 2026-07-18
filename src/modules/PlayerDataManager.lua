-- PlayerDataManager.lua - Gestionare date jucători
local PlayerDataManager = {}
local DataStoreService = game:GetService("DataStoreService")
local playerDataStore = DataStoreService:GetDataStore("PlayerData_v1")

local DEFAULT_PLAYER_DATA = {
	coins = 0,
	cash = 1000,
	godCoins = 0,
	godPoints = 0,
	xp = 0,
	level = 1,
	reb = 0,
	pets = {},
	titles = {},
	badges = {},
	vip = false,
	vipPlus = false,
	createdAt = os.time(),
	lastLogin = os.time(),
	playTime = 0,
	statistics = {
		bossesDefeated = 0,
		pvpKills = 0,
		deaths = 0,
		obbiesCompleted = 0,
		totalXP = 0
	},
	achievements = {},
	inventory = {},
	backpack = {},
	codes = {}
}

function PlayerDataManager:LoadPlayerData(player)
	local userId = player.UserId
	local success, data = pcall(function()
		return playerDataStore:GetAsync(tostring(userId))
	end)
	
	if success then
		if data then
			return data
		else
			return table.clone(DEFAULT_PLAYER_DATA)
		end
	else
		warn("Failed to load data for "..player.Name.." - "..tostring(data))
		return table.clone(DEFAULT_PLAYER_DATA)
	end
end

function PlayerDataManager:SavePlayerData(player, playerData)
	local userId = player.UserId
	local success, err = pcall(function()
		playerDataStore:SetAsync(tostring(userId), playerData)
	end)
	
	if not success then
		warn("Failed to save data for "..player.Name.." - "..tostring(err))
	end
end

function PlayerDataManager:AddCoins(playerData, amount)
	playerData.coins = playerData.coins + amount
	return playerData.coins
end

function PlayerDataManager:AddCash(playerData, amount)
	playerData.cash = playerData.cash + amount
	return playerData.cash
end

function PlayerDataManager:AddGodCoins(playerData, amount)
	playerData.godCoins = playerData.godCoins + amount
	return playerData.godCoins
end

function PlayerDataManager:AddGodPoints(playerData, amount)
	playerData.godPoints = playerData.godPoints + amount
	return playerData.godPoints
end

function PlayerDataManager:AddXP(playerData, amount)
	playerData.xp = playerData.xp + amount
	playerData.statistics.totalXP = playerData.statistics.totalXP + amount
	
	-- Level up system
	local xpPerLevel = 1000
	while playerData.xp >= xpPerLevel do
		playerData.level = playerData.level + 1
		playerData.xp = playerData.xp - xpPerLevel
		xpPerLevel = xpPerLevel * 1.1
	end
	
	return playerData.xp, playerData.level
end

function PlayerDataManager:AddRebirth(playerData)
	playerData.reb = playerData.reb + 1
	return playerData.reb
end

return PlayerDataManager