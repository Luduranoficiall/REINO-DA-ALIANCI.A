local Spawner = require("src.systems.spawner")

local world6 = {
    solid = {},
    bgColor = {0.2,0.2,0.35}
}

function world6.load()
    world6.solid = {
        {x=0, y=660, w=4200, h=60},
        {x=350, y=580, w=200, h=40},
        {x=650, y=540, w=200, h=40},
        {x=950, y=500, w=220, h=40},
        {x=1300, y=460, w=220, h=40},
        {x=1700, y=440, w=250, h=40},
        {x=2100, y=500, w=250, h=40},
        {x=2500, y=560, w=250, h=40},
        {x=2900, y=480, w=250, h=40},
    }

    Spawner.spawnEnemy(require("src.core.enemy").new(680, 510))
    Spawner.spawnEnemy(require("src.core.enemy").new(1020, 470))
    Spawner.spawnEnemy(require("src.core.enemy").new(1380, 430))
    Spawner.spawnEnemy(require("src.core.enemy").new(1780, 410))
    Spawner.spawnEnemy(require("src.core.enemy").new(2200, 480))
end

function world6.draw()
    love.graphics.clear(world6.bgColor)
    love.graphics.setColor(0.4,0.4,0.6)

    for _,b in ipairs(world6.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end

    love.graphics.setColor(1,1,1)
end

return world6
