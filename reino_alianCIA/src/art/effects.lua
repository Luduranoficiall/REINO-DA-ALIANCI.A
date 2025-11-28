local Particles = require("src.art.particles")

local Effects = {}

function Effects.land(x, y)
    Particles.emit(x, y, {0.8,0.8,0.8}, 20)
end

function Effects.dash(x, y)
    Particles.emit(x, y, {0.4,0.6,1}, 40)
end

function Effects.hit(x, y)
    Particles.emit(x, y, {1,0.3,0.3}, 25)
end

function Effects.bossExplode(x, y)
    Particles.emit(x, y, {1,0,1}, 60)
    Particles.emit(x, y, {0.5,0,1}, 60)
    Particles.emit(x, y, {1,0.5,0.5}, 40)
end

return Effects
