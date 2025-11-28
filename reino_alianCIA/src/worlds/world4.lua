local Spawner = require("src.systems.spawner")

local world4 = {
    solid = {},
    bgColor = {0.25,0.25,0.25}
}

function world4.load()
    world4.solid = {
        {x=0, y=660, w=3500, h=60},
        {x=400, y=560, w=260, h=40},
        {x=780, y=520, w=260, h=40},
        {x=1100, y=480, w=260, h=40},
        {x=1450, y=440, w=260, h=40},
        {x=1800, y=400, w=260, h=40},
        {x=2200, y=460, w=260, h=40},
        {x=2600, y=520, w=260, h=40},
    }

    Spawner.spawnEnemy(require("src.core.enemy").new(500, 500))
    Spawner.spawnEnemy(require("src.core.enemy").new(800, 480))
    Spawner.spawnEnemy(require("src.core.enemy").new(1300, 460))
    Spawner.spawnEnemy(require("src.core.enemy").new(1880, 380))
end

function world4.draw()
    love.graphics.clear(world4.bgColor)
    love.graphics.setColor(0.4,0.4,0.4)

    for _,b in ipairs(world4.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end
    
    love.graphics.setColor(1,1,1)
end

return world4
