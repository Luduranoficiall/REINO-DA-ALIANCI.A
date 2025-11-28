local Spawner = require("src.systems.spawner")

local world3 = {
    solid = {},
    bgColor = {0.2,0.5,0.2}
}

function world3.load()
    world3.solid = {
        {x=0, y=660, w=3000, h=60},
        {x=500, y=560, w=200, h=40},
        {x=800, y=480, w=200, h=40},
        {x=1100, y=400, w=200, h=40},
        {x=1400, y=500, w=200, h=40},
        {x=1700, y=430, w=200, h=40},
    }

    Spawner.spawnEnemy(require("src.core.enemy").new(900, 450))
    Spawner.spawnEnemy(require("src.core.enemy").new(1300, 370))
    Spawner.spawnEnemy(require("src.core.enemy").new(1650, 360))
end

function world3.draw()
    love.graphics.clear(world3.bgColor)

    love.graphics.setColor(0.1,0.4,0.1)
    for _,b in ipairs(world3.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end
    love.graphics.setColor(1,1,1)
end

return world3
