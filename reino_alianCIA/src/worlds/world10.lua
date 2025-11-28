local Spawner = require("src.systems.spawner")
local Boss = require("src.core.boss")

local world10 = {
    solid = {},
    bgColor = {0.05, 0.05, 0.1},
    bossSpawned = false
}

function world10.load()
    world10.solid = {
        {x=0, y=660, w=5000, h=60},
        {x=600, y=560, w=300, h=40},
        {x=1100, y=520, w=300, h=40},
        {x=1700, y=500, w=400, h=40},
    }

    -- Inimigos finais (sentinelas do boss)
    Spawner.spawnEnemy(require("src.core.enemy").new(750, 530))
    Spawner.spawnEnemy(require("src.core.enemy").new(1300, 500))
    Spawner.spawnEnemy(require("src.core.enemy").new(2200, 470))
end

function world10.update(dt, player)
    if not world10.bossSpawned and player.x > 1800 then
        world10.bossSpawned = true
        local b = Boss.new(2000, 400)
        b.maxHP = b.hp
        Spawner.spawnBoss(b)
    end
end

function world10.draw()
    love.graphics.clear(world10.bgColor)

    love.graphics.setColor(0.2,0.2,0.3)
    for _,b in ipairs(world10.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end

    -- Efeito visual do mundo
    love.graphics.setColor(0.5,0.3,1,0.1)
    love.graphics.rectangle("fill", 0, 0, 5000, 720)

    love.graphics.setColor(1,1,1)
end

return world10
