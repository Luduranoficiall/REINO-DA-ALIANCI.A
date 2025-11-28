-- Jardins do Tempo
local Player = require("src.player")
local Game = require("src.game")
local w = {}
function w.load() end
function w.update(dt) end
function w.draw()
    love.graphics.setColor(0.6,1,0.6)
    love.graphics.rectangle("fill",0,0,3000,720)
    love.graphics.print("Jardins do Tempo",20,20)
end
function w.keypressed(key)
    if key=="up" then Game.loadWorld(9) end
end
return w
