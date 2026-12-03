local checkForAlcoholPoisoning = require("functions/BUCheckForAlcoholPoisoning")
local handleDrinkUrge = require("functions/BUHandleDrinkUrge")
local checkForDrunkenStumble = require("functions/BUCheckForDrunkenStumble")
local checkForVomit = require("functions/BUCheckForVomit")

Events.EveryTenMinutes.Add(function()
  local player = getPlayer()
  if not player or player:isDead() then return end
  BU.util.PrintPlayerInfo(player)
end)

Events.EveryOneMinute.Add(checkForDrunkenStumble)

if isMultiplayer() then return end

--Check to see if the player vomitted
Events.EveryTenMinutes.Add(function()
  checkForVomit(getPlayer())
end)

---Handle player's urge to drink
Events.EveryHours.Add(function()
  handleDrinkUrge(getPlayer())
end)

Events.EveryTenMinutes.Add(function() 
  local player = getPlayer()
  if not player or player:isDead() then return end

  local isLostInTheSauce = checkForAlcoholPoisoning(player)
  if not isLostInTheSauce then
    BU.cmd.setModDataValue(
      player, 
      "isLostInTheSauce", 
      isLostInTheSauce
    )
  end
end)