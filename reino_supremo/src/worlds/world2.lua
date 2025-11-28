local Player = require("src.player")
local Game = require("src.game")

local world = {}

local crystals = {}
local collected = 0

function world.load()
    crystals = {}
    for i=1,5 do
        table.insert(crystals,{
            x=400 + i*200,
            y=550 - (i%2)*80,
            w=25,h=25,
            active=true
        })
    end

    collected = 0
end

function world.update(dt)
    for _,c in ipairs(crystals) do
        if c.active and 
        Player.x < c.x+c.w and Player.x+Player.w > c.x and
        Player.y < c.y+c.h and Player.y+Player.h > c.y then
            c.active=false
            collected = collected + 1
        end
    end
end

function world.draw()
    -- fundo
    love.graphics.setColor(0.1,0.5,0.2)
    love.graphics.rectangle("fill",0,0,2500,720)

    -- cristais
    for _,c in ipairs(crystals) do
        if c.active then
            love.graphics.setColor(0,1,1)
            love.graphics.rectangle("fill",c.x,c.y,c.w,c.h)
        end
    end

    love.graphics.print("Cristais: "..collected.."/5",20,20)
end

function world.keypressed(key)
    if collected >= 5 then
        if key=="up" or key=="space" then
            Game.loadWorld(3)
        end
    end
end

return world
