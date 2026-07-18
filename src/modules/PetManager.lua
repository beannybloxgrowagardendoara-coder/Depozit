-- PetManager.lua - Gestionare Pets
local PetManager = {}

local PET_RARITIES = {
	{
		name = "common",
		chance = 0.50,
		bonus = { speed = 1, points = 0.5 },
		color = Color3.fromRGB(200, 200, 200)
	},
	{
		name = "uncommon",
		chance = 0.30,
		bonus = { speed = 2, points = 1 },
		color = Color3.fromRGB(0, 255, 0)
	},
	{
		name = "rare",
		chance = 0.15,
		bonus = { speed = 3, points = 2, cash = 0.5 },
		color = Color3.fromRGB(0, 100, 255)
	},
	{
		name = "epic",
		chance = 0.04,
		bonus = { speed = 5, points = 3, cash = 1 },
		color = Color3.fromRGB(200, 0, 255)
	},
	{
		name = "legendary",
		chance = 0.01,
		bonus = { speed = 10, points = 5, cash = 2, double = true },
		color = Color3.fromRGB(255, 215, 0)
	}
}

local MAX_PETS = 5

function PetManager:GetRarities()
	return PET_RARITIES
end

function PetManager:RollPetRarity()
	local rand = math.random()
	local cumulative = 0
	
	for _, rarity in ipairs(PET_RARITIES) do
		cumulative = cumulative + rarity.chance
		if rand <= cumulative then
			return rarity
		end
	end
	
	return PET_RARITIES[1]
end

function PetManager:CreatePet()
	local rarity = PetManager:RollPetRarity()
	return {
		id = "pet_"..tostring(math.random(10000000)),
		rarity = rarity.name,
		bonus = rarity.bonus,
		color = rarity.color,
		name = rarity.name.." Pet",
		createdAt = os.time()
	}
end

function PetManager:CanAddPet(playerData)
	local petCount = #(playerData.pets or {})
	return petCount < MAX_PETS
end

function PetManager:AddPet(playerData)
	if not PetManager:CanAddPet(playerData) then
		return false, "Pet inventory full (Max: "..MAX_PETS..")"
	end
	
	playerData.pets = playerData.pets or {}
	local pet = PetManager:CreatePet()
	table.insert(playerData.pets, pet)
	
	return true, pet
end

function PetManager:GetPetBonus(pet)
	return pet.bonus
end

return PetManager