-- Torre Infinita
local Player = require("src.player")
local Game = require("src.game")
local w = {}
function w.load() end
function w.update(dt) end
function w.draw()
    love.graphics.setColor(0.5,0.7,1)
    love.graphics.rectangle("fill",0,0,3000,720)
    love.graphics.print("Torre Infinita",20,20)
end
function w.keypressed(key)
    if key=="up" then Game.loadWorld(10) end
end
return w
