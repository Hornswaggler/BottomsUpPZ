-- local BU = require "BU"

---@param player IsoPlayer
---@return boolean
local function checkForAlcoholPoisoning(player)
  local stats = player:getStats()
  local drunkenness = stats:get(CharacterStat.INTOXICATION)
  if not drunkenness then return false end

  print(player:getUsername() .. " Drunkenness: " .. tostring(drunkenness))

  if drunkenness >= BU.cfg.ALCOHOL_POISONING_THRESHOLD then
    --tolerance? 5?
    -- 5 * 85 = 425

    -- 0.1 * 85 = 8.5

    -- local tolerance = BU.cmd.getModDataValue(player, "tolerance") or 0
    -- local alcoholPoisoningThreshold = tolerance * BU.cfg.ALCOHOL_POISONING_THRESHOLD
    -- print("Player tolerance: " .. tostring(tolerance) .. " Player: " .. tostring(player:getUsername()) .. " Alcohol Poisoning Threshold: " .. tostring(alcoholPoisoningThreshold))
    -- print("Config threshold: " .. tostring(BU.cfg.ALCOHOL_POISONING_THRESHOLD))
    -- print("Player health: " .. tostring(player:getBodyDamage():getOverallBodyHealth()))
    -- print("last time user had drink CAP:" .. tostring(BU.cmd.getModDataValue(player, "lastDrinkTimestamp")))

    -- bodyDamage:getOverallBodyHealth()
    -- bodyDamage:ReduceGeneralHealth(damageAmount)
    -- local bodyDamage = player:getBodyDamage()
  end

  -- todo alter output weighted by tolerance
  return drunkenness >= BU.cfg.ALCOHOL_POISONING_THRESHOLD
end

-- Events.EveryTenMinutes.Add(checkForAlcoholPoisoning)

return checkForAlcoholPoisoning