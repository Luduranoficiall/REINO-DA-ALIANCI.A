multiplayer = {
    players = {}
}

function multiplayer.connect(name)
    table.insert(multiplayer.players, {
        name = name,
        level = love.math.random(1, 40),
        x = love.math.random(200, 1000),
        y = love.math.random(200, 1000)
    })
end

function multiplayer.update(dt)
end

function multiplayer.draw()
    for _,p in ipairs(multiplayer.players) do
        love.graphics.setColor(0.3,1,0.3)
        love.graphics.circle("fill", p.x, p.y, 15)
        love.graphics.setColor(1,1,1)
        love.graphics.print(p.name .. " (Lv." .. p.level .. ")", p.x - 30, p.y - 30)
    end
end
