enemy_ai = {
    list = {}
}

function enemy_ai.spawn(x,y,worldID)
    table.insert(enemy_ai.list, {
        x=x, y=y,
        speed=80,
        range=200,
        worldID=worldID,
        hp=40 + worldID*10,
        maxHP=40 + worldID*10
    })
end

function enemy_ai.update(dt)
    for _,e in ipairs(enemy_ai.list) do
        local dx = player.x - e.x
        local dy = player.y - e.y
        local dist = math.sqrt(dx*dx + dy*dy)
        if dist < e.range then
            e.x = e.x + (dx/dist) * e.speed * dt
            e.y = e.y + (dy/dist) * e.speed * dt
        end
        if dist < 30 then
            battle.start(currentWorld, 1, false)
        end
    end
end

function enemy_ai.draw()
    love.graphics.setColor(1,0.3,0.3)
    for _,e in ipairs(enemy_ai.list) do
        love.graphics.circle("fill", e.x, e.y, 16)
    end
    love.graphics.setColor(1,1,1)
end
