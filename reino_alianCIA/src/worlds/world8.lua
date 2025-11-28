local Spawner = require("src.systems.spawner")

local world8 = {
    solid = {},
    bgColor = {0.15,0.35,0.15}
}

function world8.load()
    world8.solid = {
        {x=0, y=660, w=4500, h=60},

        -- plataformas flutuantes
        {x=450, y=580, w=200, h=40},
        {x=850, y=520, w=200, h=40},
        {x=1200, y=480, w=200, h=40},
        {x=1500, y=440, w=200, h=40},

        -- plataformas verticais
        {x=1900, y=500, w=200, h=40},
        {x=1900, y=420, w=200, h=40},
        {x=1900, y=340, w=200, h=40},
        {x=1900, y=260, w=200, h=40},
        
        -- caminho final
        {x=2300, y=480, w=200, h=40},
        {x=2600, y=540, w=200, h=40},
        {x=3000, y=500, w=250, h=40},
    }

    Spawner.spawnEnemy(require("src.core.enemy").new(700, 550))
    Spawner.spawnEnemy(require("src.core.enemy").new(1100, 460))
    Spawner.spawnEnemy(require("src.core.enemy").new(1700, 400))
    Spawner.spawnEnemy(require("src.core.enemy").new(2400, 450))
end

function world8.draw()
    love.graphics.clear(world8.bgColor)

    love.graphics.setColor(0.25,0.45,0.25)
    for _,b in ipairs(world8.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end
    
    love.graphics.setColor(1,1,1)
end

return world8
