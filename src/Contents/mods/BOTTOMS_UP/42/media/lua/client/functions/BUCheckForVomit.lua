---@param player IsoPlayer
local function performVomit(player)
  if not player or player:isDead() then return end
  player:Say("I don't feel so good...")
  ISTimedActionQueue.add(BUTimedActionVomit:new(player))
end

---@param player IsoPlayer
---@param amount number
local function increaseNausea(player, amount)
  if not player or player:isDead() then return end
  player:getStats():add(CharacterStat.FOOD_SICKNESS, amount);
  getCore():setBlinkingMoodle("Sick");
end

---@param player IsoPlayer
local function checkForVomit(player)
  if not player or player:isDead() then return end
  if(BU.cmd.getModDataValue(player, "isLostInTheSauce")) then
    increaseNausea(player, BU.cfg.BASE_NAUSEA_DELTA * BU.cmd.getModDataValue(player, "tolerance"))
    performVomit(player)
  else
    increaseNausea(player, BU.cfg.BASE_NAUSEA_DELTA * BU.cmd.getModDataValue(player, "tolerance") * -1)
  end
end

return checkForVomit