-- Coração do Infinito
local Player = require("src.player")
local Game = require("src.game")
local w = {}
function w.load() end
function w.update(dt) end
function w.draw()
    love.graphics.setColor(0.2,0.8,1)
    love.graphics.rectangle("fill",0,0,3000,720)
    love.graphics.print("Coração do Infinito",20,20)
end
function w.keypressed(key)
    if key=="up" then Game.loadWorld("boss_room") end
end
return w
