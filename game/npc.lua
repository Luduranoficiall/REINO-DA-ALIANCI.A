npc = {
    list = {}
}

function npc.add(name, x, y, dialogID)
    table.insert(npc.list, {
        name = name,
        x = x,
        y = y,
        dialogID = dialogID
    })
end

function npc.update(dt)
end

function npc.draw()
    for _,n in ipairs(npc.list) do
        love.graphics.setColor(0.2, 0.8, 1)
        love.graphics.rectangle("fill", n.x-16, n.y-16, 32, 32)
        love.graphics.setColor(1,1,1)
    end
end
