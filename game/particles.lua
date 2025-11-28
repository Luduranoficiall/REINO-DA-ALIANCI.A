particles = {}

function particles.load()
    local ok, img = pcall(love.graphics.newImage, "assets/ui/particle.png")
    if ok then
        particles.system = love.graphics.newParticleSystem(img, 200)
        particles.system:setParticleLifetime(0.5, 1.2)
        particles.system:setEmissionRate(60)
        particles.system:setSizes(0.3, 0.1)
        particles.system:setSpread(math.pi)
    end
end

function particles.emitBurst(x, y, n)
    if particles.system then
        particles.system:setPosition(x, y)
        particles.system:emit(n or 40)
    end
end

function particles.update(dt)
    if particles.system then
        particles.system:update(dt)
    end
end

function particles.draw()
    if particles.system then
        love.graphics.draw(particles.system)
    end
end
