local Particles = {
    list = {}
}

function Particles.emit(x, y, color, amount)
    for i=1,amount do
        table.insert(Particles.list, {
            x=x, y=y,
            vx=(math.random()-0.5)*200,
            vy=(math.random()-0.5)*200,
            size=math.random(2,5),
            life=0.4,
            color=color
        })
    end
end

function Particles.update(dt)
    for i=#Particles.list,1,-1 do
        local p = Particles.list[i]
        p.x = p.x + p.vx*dt
        p.y = p.y + p.vy*dt
        p.life = p.life - dt
        p.vy = p.vy + 900 * dt

        if p.life <= 0 then
            table.remove(Particles.list, i)
        end
    end
end

function Particles.draw()
    for _,p in ipairs(Particles.list) do
        love.graphics.setColor(p.color[1], p.color[2], p.color[3], p.life*2)
        love.graphics.rectangle("fill", p.x, p.y, p.size, p.size)
    end
    love.graphics.setColor(1,1,1)
end

return Particles
