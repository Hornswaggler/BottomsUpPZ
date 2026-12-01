local checkForAlcoholPoisoning = require("functions/BUCheckForAlcoholPoisoning")
local performVomit = require("functions/BUPerformVomit")
local increaseNausea = require("functions/BUIncreaseNausea")
local handleDrinkUrge = require("functions/BUHandleDrinkUrge")
local checkForDrunkenStumble = require("functions/BUCheckForDrunkenStumble")

Events.EveryTenMinutes.Add(function()
  local player = getPlayer()
  if not player or player:isDead() then return end
  BU.util.PrintPlayerInfo(player)

  if(BU.cmd.getModDataValue(player, "isLostInTheSauce")) then
    increaseNausea(player, BU.cfg.BASE_NAUSEA_DELTA * BU.cmd.getModDataValue(player, "tolerance"))
    performVomit(player)
  else
    increaseNausea(player, BU.cfg.BASE_NAUSEA_DELTA * BU.cmd.getModDataValue(player, "tolerance") * -1)
  end
end)

Events.EveryOneMinute.Add(checkForDrunkenStumble)

if isMultiplayer() then return end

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