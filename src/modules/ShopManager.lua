-- ShopManager.lua - Gestionare shop
local ShopManager = {}

local SHOP_ITEMS = {
	-- Speed Items
	{
		id = "speed_1",
		name = "Speed Boost +1",
		type = "speed",
		cost = 50,
		currency = "coins",
		value = 1,
		description = "Crește viteza cu 1"
	},
	{
		id = "speed_5",
		name = "Speed Boost +5",
		type = "speed",
		cost = 200,
		currency = "coins",
		value = 5,
		description = "Crește viteza cu 5"
	},
	
	-- Rebirth Items
	{
		id = "rebirth_1",
		name = "Rebirth +1",
		type = "rebirth",
		cost = 300,
		currency = "coins",
		value = 1,
		description = "Te ajuta puțin: +3 puncte per click, +3 cash per task"
	},
	{
		id = "rebirth_pack",
		name = "Rebirth Pack",
		type = "rebirth",
		cost = 800,
		currency = "cash",
		value = 5,
		description = "5 Rebirthuri"
	},
	
	-- VIP
	{
		id = "vip_1month",
		name = "VIP 1 Month",
		type = "vip",
		cost = 990000,
		currency = "cash",
		value = 1,
		description = "Te ajuta foarte mult! +100 points, +100 Cash la spin"
	},
	{
		id = "vip_plus",
		name = "VIP+ Premium",
		type = "vip_plus",
		cost = 2500000,
		currency = "godCoins",
		value = 1,
		description = "Premium VIP cu beneficii suplimentare"
	},
	
	-- Obby Levels
	{
		id = "obby_level_50",
		name = "Unlock Obby Level 50+",
		type = "obby_level",
		cost = 100000,
		currency = "cash",
		value = 50,
		description = "Desblochează accesul la nivelele extreme"
	},
	
	-- Utility
	{
		id = "coins_boost",
		name = "+1 Coins Button",
		type = "utility",
		cost = 500,
		currency = "coins",
		value = 1,
		description = "Adăugă un buton de +1 coins"
	},
	{
		id = "points_boost",
		name = "+1 Points Button",
		type = "utility",
		cost = 500,
		currency = "coins",
		value = 1,
		description = "Adăugă un buton de +1 points"
	}
}

function ShopManager:GetAllItems()
	return SHOP_ITEMS
end

function ShopManager:GetItemById(itemId)
	for _, item in ipairs(SHOP_ITEMS) do
		if item.id == itemId then
			return item
		end
	end
	return nil
end

function ShopManager:GetItemsByType(itemType)
	local items = {}
	for _, item in ipairs(SHOP_ITEMS) do
		if item.type == itemType then
			table.insert(items, item)
		end
	end
	return items
end

function ShopManager:CanAfford(playerData, item)
	local currency = playerData[item.currency]
	return currency >= item.cost
end

function ShopManager:PurchaseItem(playerData, item)
	if not ShopManager:CanAfford(playerData, item) then
		return false, "Insufficient funds"
	end
	
	playerData[item.currency] = playerData[item.currency] - item.cost
	
	if item.type == "speed" then
		playerData.stats = playerData.stats or {}
		playerData.stats.speed = (playererData.stats.speed or 0) + item.value
	elseif item.type == "rebirth" then
		playerData.reb = playerData.reb + item.value
	elseif item.type == "vip" then
		playerData.vip = true
	elseif item.type == "vip_plus" then
		playerData.vipPlus = true
	end
	
	return true, "Purchase successful"
end

return ShopManager