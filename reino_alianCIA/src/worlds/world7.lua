local Spawner = require("src.systems.spawner")

local world7 = {
    solid = {},
    bgColor = {0.05,0.05,0.08}
}

function world7.load()
    world7.solid = {
        {x=0, y=660, w=4500, h=60},   -- chão principal
        {x=350, y=560, w=140, h=40},
        {x=650, y=500, w=140, h=40},
        {x=950, y=460, w=140, h=40},
        {x=1250, y=420, w=140, h=40},
        {x=1600, y=380, w=180, h=40},
        {x=2000, y=430, w=180, h=40},
        {x=2400, y=480, w=180, h=40},
        {x=2800, y=540, w=200, h=40},
    }

    Spawner.spawnEnemy(require("src.core.enemy").new(580, 480))
    Spawner.spawnEnemy(require("src.core.enemy").new(850, 440))
    Spawner.spawnEnemy(require("src.core.enemy").new(1150, 410))
    Spawner.spawnEnemy(require("src.core.enemy").new(1700, 350))
    Spawner.spawnEnemy(require("src.core.enemy").new(2500, 450))
end

function world7.draw()
    love.graphics.clear(world7.bgColor)

    love.graphics.setColor(0.15,0.15,0.2)
    for _,b in ipairs(world7.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end
    
    love.graphics.setColor(1,1,1)
end

return world7
