local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onDefend(server, battle, unit, other, payload)
    if not unit:isAlive() then return end
    server:addUnitBonus(battle, unit, {
        type = self.bonusType,
        val = self.val,
        duration = "STACK_GETS_TURN"
    }, true)
end

return Script
