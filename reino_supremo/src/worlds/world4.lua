local Player = require("src.player")
local Game = require("src.game")

local w={}
local pillars={}
local activated=0

function w.load()
    pillars={
        {x=500,y=580,w=40,h=80,a=false},
        {x=900,y=520,w=40,h=80,a=false},
        {x=1400,y=560,w=40,h=80,a=false}
    }
    activated=0
end

function w.update(dt)
end

function w.draw()
    love.graphics.setColor(0.2,0.2,0.3)
    love.graphics.rectangle("fill",0,0,3000,720)

    for _,p in ipairs(pillars) do
        if p.a then
            love.graphics.setColor(0,1,1)
        else
            love.graphics.setColor(0,0.8,1)
        end
        love.graphics.rectangle("fill",p.x,p.y,p.w,p.h)
    end

    love.graphics.print("Pilares: "..activated.."/3",20,20)
end

function w.keypressed(key)
    if key=="e" then
        for _,p in ipairs(pillars) do
            if not p.a and math.abs(Player.x - p.x) < 70 then
                p.a=true
                activated=activated+1
            end
        end
    end

    if activated>=3 and key=="up" then
        Game.loadWorld(5)
    end
end

return w
