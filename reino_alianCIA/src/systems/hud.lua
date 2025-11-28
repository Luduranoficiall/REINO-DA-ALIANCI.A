
--[[
HUD AAA
Visual aprimorado, padronizado, suporte a buffs/debuffs e responsividade.
]]

local HUD = {}

function HUD.draw(player, boss, buffs)
    -- Barra de HP do player
    love.graphics.setColor(0, 0, 0, 0.4)
    love.graphics.rectangle("fill", 20, 20, 220, 50)
    love.graphics.setColor(0.2,0.7,1)
    local hpw = math.max((player.hp or 100)/100 * 200, 2)
    love.graphics.rectangle("fill", 30, 30, hpw, 20)
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("HP: " .. (player.hp or 100), 30, 10)

    -- Buffs/debuffs
    if buffs then
        for i, buff in ipairs(buffs) do
            love.graphics.setColor(buff.color or {1,1,0})
            love.graphics.print(buff.name, 30 + i*60, 55)
        end
        love.graphics.setColor(1,1,1)
    end

    -- Barra de HP do boss
    if boss then
        love.graphics.setColor(0,0,0,0.4)
        love.graphics.rectangle("fill", 400, 20, 400, 30)
        love.graphics.setColor(1,0,0)
        local w = math.max((boss.hp / boss.maxHP) * 380, 2)
        love.graphics.rectangle("fill", 410, 25, w, 20)
        love.graphics.setColor(1,1,1)
        love.graphics.print("Boss HP", 410, 5)
    end
end

return HUD
