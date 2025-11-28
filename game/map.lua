map = {}

function map.update(dt)
    local speed = 200 * dt

    if love.keyboard.isDown("w") then player.y = player.y - speed end
    if love.keyboard.isDown("s") then player.y = player.y + speed end
    if love.keyboard.isDown("a") then player.x = player.x - speed end
    if love.keyboard.isDown("d") then player.x = player.x + speed end
end

function map.draw()
    tilemap.draw()
    love.graphics.setColor(1,1,1)
    love.graphics.circle("fill", player.x, player.y, 20)
    npc.draw()
end
