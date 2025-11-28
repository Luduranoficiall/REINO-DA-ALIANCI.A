local Player = require("src.player")
local Game = require("src.game")

local world = {}
local enemies = {}

function world.load()
    enemies = {}
    for i=1,4 do
        table.insert(enemies,{
            x=500+i*250,
            y=600-(i%2)*100,
            w=30,h=30,
            vx=(i%2==0 and 80 or -80),
            alive=true
        })
    end
end

function world.update(dt)
    for _,e in ipairs(enemies) do
        if e.alive then
            e.x = e.x + e.vx*dt
            if e.x < 200 or e.x > 2000 then e.vx = -e.vx end

            if Player.x < e.x+e.w and Player.x+Player.w > e.x and
            Player.y < e.y+e.h and Player.y+Player.h > e.y then
                Player.reset()
            end
        end
    end
end

function world.draw()
    love.graphics.setColor(0.05,0.05,0.1)
    love.graphics.rectangle("fill",0,0,3000,720)

    -- círculo de luz
    love.graphics.setColor(1,1,1,0.1)
    love.graphics.circle("fill",Player.x+16,Player.y+24,200)

    -- inimigos
    love.graphics.setColor(0.8,0.1,0.1)
    for _,e in ipairs(enemies) do
        if e.alive then
            love.graphics.rectangle("fill",e.x,e.y,e.w,e.h)
        end
    end
end

function world.keypressed(key)
    if key=="up" then
        Game.loadWorld(4)
    end
end

return world
