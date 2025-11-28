local Player = require("src.player")
local Dialog = require("src.dialog")
local Game = require("src.game")

local world = {}

local platforms = {}
local npc = nil
local portal = nil

function world.load()
    platforms = {
        {x=0, y=650, w=2000, h=80},
        {x=300, y=570, w=200, h=20},
        {x=650, y=520, w=200, h=20}
    }

    npc = {
        x=150, y=600, w=30,h=50,
        dialog={
            "Bem-vindo ao Vale da Origem.",
            "Use as setas para mover.",
            "Aperte espaço para pular.",
            "Siga até o portal."
        },
        talked=false
    }

    portal = { x=1800, y=560, w=40, h=80 }

    Player.reset()
end

function world.update(dt)
end

function world.draw()
    love.graphics.setColor(0.3,0.6,1)
    love.graphics.rectangle("fill",0,0,3000,720)

    love.graphics.setColor(0.4,0.4,0.4)
    for _,p in ipairs(platforms) do
        love.graphics.rectangle("fill",p.x,p.y,p.w,p.h)
    end

    -- npc
    love.graphics.setColor(0.2,1,0.5)
    love.graphics.rectangle("fill",npc.x,npc.y,npc.w,npc.h)

    -- portal
    love.graphics.setColor(0.6,0.2,1)
    love.graphics.rectangle("fill",portal.x,portal.y,portal.w,portal.h)

    Dialog.draw()
end

function world.keypressed(key)
    -- NPC
    if key=="e" and math.abs(Player.x - npc.x) < 80 then
        if not npc.talked then
            npc.talked=true
            Dialog.start("Mentor",npc.dialog)
        end
    end

    -- Portal
    if (key=="up" or key=="w" or key=="space") and 
    Player.x+Player.w > portal.x and Player.x < portal.x+portal.w then
        Game.loadWorld(2)
    end

    Dialog.keypressed(key)
end

return world
