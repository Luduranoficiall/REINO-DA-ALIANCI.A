portals = {
    list = {}
}

function portals.add(x,y,toWorld)
    table.insert(portals.list, {x=x,y=y,to=toWorld})
end

function portals.update(dt)
    for _,p in ipairs(portals.list) do
        if math.abs(player.x - p.x) < 20 and math.abs(player.y - p.y) < 20 then
            currentWorld = p.to
            scenes.goto("fase")
        end
    end
end

function portals.draw()
    love.graphics.setColor(0.5,0.6,1)
    for _,p in ipairs(portals.list) do
        love.graphics.circle("fill", p.x, p.y, 24)
    end
    love.graphics.setColor(1,1,1)
end
