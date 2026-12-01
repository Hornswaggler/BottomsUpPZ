--- TODO: only do this if the player has the trait?
---@param player IsoPlayer
local function handleDrinkUrge(player)
  print("Handling Urge for player: " .. player:getUsername())
  if not player or player:isDead() then return end

  local dailyConsumptionTarget = BU.cmd.getModDataValue(player, "dailyConsumptionTarget")
  BU.cmd.updateDailyConsumptionRemaining(player, dailyConsumptionTarget / 12)

  local consumptionRemaining = tonumber(BU.cmd.getModDataValue(player, "dailyConsumptionRemaining")) or 0
  local dailyPercentage = consumptionRemaining / dailyConsumptionTarget
  local stressDelta = dailyPercentage > 1 and 1 or dailyPercentage < -1 and -1 or dailyPercentage

  print("Stress Delta: " .. tostring(stressDelta) .. " Player: " .. player:getUsername())
  player:getStats():add(CharacterStat.STRESS, stressDelta * 100)
end

return handleDrinkUrge
