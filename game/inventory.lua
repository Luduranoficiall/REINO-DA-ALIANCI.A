inventory = {
    items = {},
    visible = false
}

function inventory.add(item)
    table.insert(inventory.items, item)
end

function inventory.toggle()
    inventory.visible = not inventory.visible
end

function inventory.draw()
    if not inventory.visible then return end
    love.graphics.setColor(0,0,0,0.7)
    love.graphics.rectangle("fill", 900, 40, 350, 600)
    love.graphics.setColor(1,1,1)
    love.graphics.print("INVENTÁRIO", 950, 60)
    local y = 120
    for _,item in ipairs(inventory.items) do
        love.graphics.print("- " .. item, 950, y)
        y = y + 30
    end
end

function inventory.mousePressed(x,y,button)
    if button == 1 and x > 900 then
        inventory.toggle()
    end
end
