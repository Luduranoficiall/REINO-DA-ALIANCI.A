local Spawner = require("src.systems.spawner")

local world2 = {
    solid = {},
    bgColor = {0.1,0.1,0.15}
}

function world2.load()
    world2.solid = {
        {x=0, y=660, w=3000, h=60},
        {x=300, y=580, w=180, h=40},
        {x=600, y=520, w=180, h=40},
        {x=900, y=460, w=180, h=40},
        {x=1200, y=520, w=180, h=40},
    }

    Spawner.spawnEnemy(require("src.core.enemy").new(700, 500))
    Spawner.spawnEnemy(require("src.core.enemy").new(1000, 430))
end

function world2.draw()
    love.graphics.clear(world2.bgColor)

    love.graphics.setColor(0.2,0.2,0.3)
    for _,b in ipairs(world2.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end
    love.graphics.setColor(1,1,1)
end

return world2
