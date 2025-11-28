objects = {
    list = {}
}

function objects.add(obj)
    table.insert(objects.list, obj)
end

function objects.draw()
    for _,o in ipairs(objects.list) do
        love.graphics.draw(o.sprite, o.x, o.y)
    end
end
