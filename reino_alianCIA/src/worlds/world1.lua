local Spawner = require("src.systems.spawner")

local world1 = {
    solid = {},
    bgColor = {0.5, 0.8, 1}
}

function world1.load()
    world1.solid = {
        {x=0, y=660, w=3000, h=60},
        {x=400, y=500, w=200, h=40},
        {x=750, y=430, w=200, h=40},
    }

    Spawner.spawnEnemy(require("src.core.enemy").new(600, 300))
    Spawner.spawnEnemy(require("src.core.enemy").new(900, 300))
end

function world1.draw()
    love.graphics.clear(world1.bgColor)

    love.graphics.setColor(0.3,0.4,0.8)
    for _,b in ipairs(world1.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end
    love.graphics.setColor(1,1,1)
end

return world1
