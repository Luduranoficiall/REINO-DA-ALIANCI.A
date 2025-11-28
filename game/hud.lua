hud = {}

function hud.draw()
    love.graphics.setColor(0,0,0,0.5)
    love.graphics.rectangle("fill", 0, 0, 1280, 90)
    love.graphics.setColor(1,1,1)

    love.graphics.print("NÍVEL: " .. player.level, 20, 20)
    love.graphics.print("XP: " .. player.xp .. "/" .. player.nextLevel, 20, 50)

    love.graphics.print("HP: " .. player.hp .. "/" .. player.maxHP, 300, 20)
    love.graphics.print("ATQ: " .. player.attack, 300, 50)

    love.graphics.print("OURO: " .. player.gold, 500, 20)
    love.graphics.print("COMPANHEIRO: " .. marido.name, 500, 50)
end
