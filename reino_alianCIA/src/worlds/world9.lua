local Spawner = require("src.systems.spawner")

local world9 = {
    solid = {},
    bgColor = {0.1,0.1,0.18}
}

function world9.load()
    world9.solid = {
        {x=0, y=660, w=4800, h=60},

        -- plataformas ascendentes
        {x=400, y=580, w=200, h=40},
        {x=700, y=520, w=180, h=40},
        {x=1000, y=460, w=160, h=40},
        {x=1300, y=400, w=140, h=40},
        {x=1550, y=340, w=120, h=40},
        {x=1800, y=300, w=120, h=40},
        {x=2100, y=250, w=150, h=40},
        {x=2400, y=200, w=180, h=40},
        {x=2650, y=160, w=180, h=40},
        
        -- área final antes do boss
        {x=3000, y=300, w=400, h=40},
    }

    -- emissários mais fortes
    Spawner.spawnEnemy(require("src.core.enemy").new(650, 500))
    Spawner.spawnEnemy(require("src.core.enemy").new(1200, 440))
    Spawner.spawnEnemy(require("src.core.enemy").new(1600, 330))
    Spawner.spawnEnemy(require("src.core.enemy").new(2100, 210))
    Spawner.spawnEnemy(require("src.core.enemy").new(2600, 140))
end

function world9.draw()
    love.graphics.clear(world9.bgColor)

    love.graphics.setColor(0.2,0.2,0.4)
    for _,b in ipairs(world9.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end
    
    love.graphics.setColor(1,1,1)
end

return world9
