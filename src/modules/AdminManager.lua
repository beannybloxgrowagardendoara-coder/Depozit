-- AdminManager.lua - Gestionare Admin Commands
local AdminManager = {}

local ADMINS = {
	["doara_banned"] = "owner",
	-- Add other admins here
}

function AdminManager:IsAdmin(playerName)
	return ADMINS[playerName] ~= nil
end

function AdminManager:IsOwner(playerName)
	return ADMINS[playerName] == "owner"
end

function AdminManager:GetRole(playerName)
	return ADMINS[playerName] or "user"
end

function AdminManager:ExecuteCommand(playerName, command, args)
	if not AdminManager:IsAdmin(playerName) then
		return false, "Not authorized"
	end
	
	local commandFunc = AdminManager["cmd_"..command]
	if commandFunc then
		return commandFunc(args)
	else
		return false, "Unknown command"
	end
end

function AdminManager:cmd_addcoins(args)
	-- /addcoins username amount
	return true, "Added coins"
end

function AdminManager:cmd_addcash(args)
	return true, "Added cash"
end

function AdminManager:cmd_addpoints(args)
	-- /addpoints username number "text"
	return true, "Added points"
end

function AdminManager:cmd_teleport(args)
	return true, "Teleported"
end

function AdminManager:cmd_kick(args)
	return true, "Player kicked"
end

function AdminManager:cmd_ban(args)
	return true, "Player banned"
end

function AdminManager:cmd_godmode(args)
	return true, "God mode enabled"
end

return AdminManager