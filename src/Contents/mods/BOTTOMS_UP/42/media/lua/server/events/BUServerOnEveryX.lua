if not isServer() then return end

local handleDrinkUrge = require("functions/BUHandleDrinkUrge")
local checkForAlcoholPoisoning = require("functions/BUCheckForAlcoholPoisoning")
local checkForVomit = require("functions/BUCheckForVomit")

---@param callback function
local function forEachPlayer(callback)
  local players = getOnlinePlayers()
  for i = 0, players:size() - 1 do
    callback(players:get(i))
  end
end

---Check each player for alcohol poisoning and update their mod data accordingly
Events.EveryTenMinutes.Add(function()
  ---@param player IsoPlayer
  forEachPlayer(function(player)
    BU.util.PrintPlayerInfo(player)

    print("Server side alcohol poisoning check for " .. player:getUsername())

    local isLostInTheSauce = checkForAlcoholPoisoning(player)
    if not isLostInTheSauce then
      BU.cmd.setModDataValue(
        player, 
        "isLostInTheSauce", 
        isLostInTheSauce
      )
    end
  end)
end)

Events.EveryTenMinutes.Add(function()
  ---@param player IsoPlayer
  forEachPlayer(function(player)
    checkForVomit(player)
  end)
end)

--handle each player(s) urge to drink
Events.EveryHours.Add(function()
  ---@param player IsoPlayer
  forEachPlayer(function(player)
    print("For each player, handling urge to drink for " .. player:getUsername())
    handleDrinkUrge(player)
  end)
end)
