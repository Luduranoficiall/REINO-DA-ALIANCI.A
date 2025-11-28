combat_effects = {
    flashes = {},
}

function combat_effects.flash(target)
    table.insert(combat_effects.flashes, {time = 0.15, target = target})
end

function combat_effects.update(dt)
    for i = #combat_effects.flashes, 1, -1 do
        local e = combat_effects.flashes[i]
        e.time = e.time - dt
        if e.time <= 0 then
            table.remove(combat_effects.flashes, i)
        end
    end
end

function combat_effects.draw()
    for _,e in ipairs(combat_effects.flashes) do
        love.graphics.setColor(1,0,0,0.2)
        love.graphics.rectangle("fill", 0, 0, 1280, 720)
        love.graphics.setColor(1,1,1)
    end
end
