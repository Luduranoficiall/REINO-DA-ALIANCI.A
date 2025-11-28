local Spawner = require("src.systems.spawner")

local world11 = {
    solid = {},
    bgColor = {0.05, 0.1, 0.25},
    time = 0
}

function world11.load()
    world11.solid = {
        {x=0, y=660, w=5500, h=60},
        {x=500, y=540, w=180, h=40},
        {x=800, y=480, w=180, h=40},
        {x=1100, y=420, w=180, h=40},
        {x=1400, y=380, w=200, h=40},
        {x=1800, y=340, w=200, h=40},
        {x=2200, y=420, w=200, h=40},
        {x=2600, y=500, w=200, h=40},
        {x=3000, y=450, w=200, h=40},
        {x=3300, y=400, w=200, h=40},
    }

    Spawner.spawnEnemy(require("src.core.enemy").new(700, 500))
    Spawner.spawnEnemy(require("src.core.enemy").new(1250, 390))
    Spawner.spawnEnemy(require("src.core.enemy").new(1950, 300))
    Spawner.spawnEnemy(require("src.core.enemy").new(2500, 470))
    Spawner.spawnEnemy(require("src.core.enemy").new(3100, 420))
end

function world11.update(dt)
    world11.time = world11.time + dt
end

function world11.draw()
    love.graphics.clear(world11.bgColor)

    -- Efeito quântico pulsante
    local pulse = math.sin(world11.time * 2) * 0.2
    love.graphics.setColor(0.2 + pulse, 0.4 + pulse, 1, 0.2)

    love.graphics.rectangle("fill", 0, 0, 5500, 720)

    love.graphics.setColor(0.3,0.3,0.7)
    for _,b in ipairs(world11.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end

    love.graphics.setColor(1,1,1)
end

return world11
