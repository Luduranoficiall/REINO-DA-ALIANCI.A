local Spawner = require("src.systems.spawner")

local world5 = {
    solid = {},
    bgColor = {0.3,0.3,0.5}
}

function world5.load()
    world5.solid = {
        {x=0, y=660, w=4000, h=60},
        {x=300, y=580, w=260, h=40},
        {x=700, y=520, w=260, h=40},
        {x=1100, y=480, w=260, h=40},
        {x=1500, y=460, w=260, h=40},
        {x=1900, y=500, w=260, h=40},
        {x=2300, y=550, w=260, h=40},
        {x=2700, y=480, w=260, h=40},
    }

    Spawner.spawnEnemy(require("src.core.enemy").new(600, 530))
    Spawner.spawnEnemy(require("src.core.enemy").new(1150, 450))
    Spawner.spawnEnemy(require("src.core.enemy").new(1600, 430))
    Spawner.spawnEnemy(require("src.core.enemy").new(2450, 520))
end

function world5.draw()
    love.graphics.clear(world5.bgColor)
    love.graphics.setColor(0.5,0.5,0.7)

    for _,b in ipairs(world5.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end
    
    love.graphics.setColor(1,1,1)
end

return world5
