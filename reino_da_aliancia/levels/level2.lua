local Player = require("src.player")
local Dialog = require("src.dialog")
local LevelManager = require("src.level_manager")

local Level = {}

local platforms = {}
local orbs = {}
local npcs = {}
local portal = {active=false}

function Level.load()
    platforms = {
        {x=0,y=460,w=2100,h=80},
        {x=300,y=380,w=200,h=20},
        {x=650,y=320,w=200,h=20},
        {x=1000,y=260,w=200,h=20}
    }

    orbs = {
        {x=310,y=340,w=20,h=20,collected=false},
        {x=660,y=280,w=20,h=20,collected=false},
        {x=1010,y=220,w=20,h=20,collected=false}
    }

    npcs = {
        {
            x=150,y=412,w=28,h=48,
            name="Guardião",
            lines={
                "Você chegou às Ruínas da Prosperidade.",
                "Aqui estão escondidos 3 Orbes de Sabedoria.",
                "Recupere todos e eu abrirei o portal para a Montanha."
            },
            talked=false
        }
    }

    portal = {x=1800,y=380,w=40,h=80,active=false}

    Player.reset()
end

function Level.update(dt)
    local collected = 0

    for _,o in ipairs(orbs) do
        if not o.collected then
            if Player.x<Player.x+Player.w and Player.x+Player.w>o.x 
            and Player.y<Player.y+Player.h and Player.y+Player.h>o.y then
                o.collected = true
            end
        end

        if o.collected then collected = collected + 1 end
    end

    if collected == 3 then
        portal.active = true
    end
end

function Level.draw()
    love.graphics.setColor(0.1,0.1,0.15)
    love.graphics.rectangle("fill",0,0,2100,540)

    love.graphics.setColor(0.3,0.3,0.3)
    for _,p in ipairs(platforms) do
        love.graphics.rectangle("fill",p.x,p.y,p.w,p.h)
    end

    for _,o in ipairs(orbs) do
        if not o.collected then
            love.graphics.setColor(0.2,1,1)
            love.graphics.circle("fill",o.x+10,o.y+10,10)
        end
    end

    for _,n in ipairs(npcs) do
        love.graphics.setColor(0.2,0.9,0.4)
        love.graphics.rectangle("fill",n.x,n.y,n.w,n.h)
        love.graphics.setColor(1,1,1)
        love.graphics.print("E",n.x+8,n.y-20)
    end

    if portal.active then
        love.graphics.setColor(0.4,0.2,0.9)
        love.graphics.rectangle("fill",portal.x,portal.y,portal.w,portal.h)
    end
end

function Level.keypressed(key)
    for _,n in ipairs(npcs) do
        if key=="e" 
        and math.abs(Player.x - n.x) < 80 
        and not n.talked then
            Dialog.start(n.name, n.lines)
            n.talked = true
        end
    end

    if key=="up" or key=="w" or key=="space" then
        if portal.active 
        and Player.x+Player.w > portal.x 
        and Player.x < portal.x+portal.w then
            LevelManager.loadLevel(3)
        end
    end
end

return Level
