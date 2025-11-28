local world12 = {
    solid = {},
    bgColor = {0.95, 0.95, 1}
}

function world12.load()
    world12.solid = {
        {x=0, y=660, w=4000, h=60},
        {x=400, y=520, w=400, h=40},
        {x=900, y=450, w=300, h=40},
        {x=1300, y=380, w=300, h=40},
    }
end

function world12.draw()
    love.graphics.clear(world12.bgColor)

    love.graphics.setColor(0.8,0.8,1)
    for _,b in ipairs(world12.solid) do
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
    end

    -- Texto final
    love.graphics.setColor(0,0,0.3)
    love.graphics.printf(
        "VOCÊ ALCANÇOU O INFINITO ABSOLUTO.\n\nO FINAL SUPREMO FOI DESBLOQUEADO.",
        0, 200, 1280, "center"
    )
end

return world12
