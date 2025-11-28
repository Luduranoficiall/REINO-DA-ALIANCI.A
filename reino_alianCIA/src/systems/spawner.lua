local Spawner = {
    enemies = {},
    items = {},
    bosses = {},
    triggers = {}
}

function Spawner.spawnEnemy(enemy)
    table.insert(Spawner.enemies, enemy)
end

function Spawner.spawnBoss(boss)
    table.insert(Spawner.bosses, boss)
end

function Spawner.spawnTrigger(trigger)
    table.insert(Spawner.triggers, trigger)
end

function Spawner.update(dt, world, player)
    for _, e in ipairs(Spawner.enemies) do e:update(dt, world, player) end
    for _, b in ipairs(Spawner.bosses) do b:update(dt, world, player) end
end

function Spawner.draw()
    for _, e in ipairs(Spawner.enemies) do e:draw() end
    for _, b in ipairs(Spawner.bosses) do b:draw() end
end

return Spawner
