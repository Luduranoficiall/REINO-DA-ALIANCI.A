local Player = require("src.player")
local Dialog = require("src.dialog")
local LevelManager = require("src.level_manager")

local Level = {}

local platforms = {}
local npcs = {}
local portal = { active = true }

function Level.load()
    platforms = {
        {x=0,y=460,w=2200,h=80},
        {x=400,y=380,w=200,h=20},
        {x=800,y=320,w=200,h=20},
        {x=1200,y=260,w=200,h=20},
        {x=1600,y=200,w=200,h=20},
    }

    portal = { x=2000, y=120, w=50, h=100, active=true }

    npcs = {
        {
            x=150, y=410, w=28,h=48,
            name="Guardião Final",
            lines={
                "Você chegou à Torre do Infinito.",
                "A luta final o aguarda.",
                "Prepare-se. Seu destino será definido agora."
            },
            talked=false
        }
    }

    Player.reset()
end

function Level.update(dt)
end

function Level.draw()
    love.graphics.setColor(0.05,0.05,0.1)
    love.graphics.rectangle("fill",0,0,2200,540)

    love.graphics.setColor(0.4,0.4,0.4)
    for _,p in ipairs(platforms) do
        love.graphics.rectangle("fill",p.x,p.y,p.w,p.h)
    end

    -- NPC
    for _,n in ipairs(npcs) do
        love.graphics.setColor(0.2,0.9,0.4)
        love.graphics.rectangle("fill", n.x,n.y,n.w,n.h)
        love.graphics.print("E", n.x+8,n.y-20)
    end

    -- portal
    love.graphics.setColor(0.4,0.2,0.9)
    love.graphics.rectangle("fill", portal.x, portal.y, portal.w, portal.h)
end

function Level.keypressed(key)
    -- NPC
    for _,n in ipairs(npcs) do
        if key=="e" and math.abs(Player.x - n.x) < 80
        and not n.talked then
            Dialog.start(n.name,n.lines)
            n.talked=true
        end
    end

    -- portal
    if key=="up" or key=="w" or key=="space" then
        if Player.x+Player.w > portal.x
        and Player.x < portal.x+portal.w then
            LevelManager.loadLevel("boss")
        end
    end
end

return Level
