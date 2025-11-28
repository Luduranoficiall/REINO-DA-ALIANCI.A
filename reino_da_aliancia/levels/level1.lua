local Player = require("src.player")
local Dialog = require("src.dialog")
local Game = require("src.game")
local LevelManager = require("src.level_manager")

local Level = {}

local platforms = {}
local coins = {}
local enemies = {}
local npcs = {}
local portal = nil

function Level.load()
    platforms = {
        {x=0, y=460, w=2000, h=80},
        {x=250, y=380, w=180, h=20},
        {x=520, y=340, w=180, h=20},
        {x=800, y=300, w=180, h=20}
    }

    coins = {
        {x=260,y=340,w=16,h=16, collected=false},
        {x=300,y=340,w=16,h=16, collected=false},
        {x=340,y=340,w=16,h=16, collected=false},
        {x=380,y=340,w=16,h=16, collected=false},
        {x=420,y=340,w=16,h=16, collected=false}
    }

    enemies = {
        {x=350, y=420, w=28, h=36, vx=60, vy=0, baseX=350, patrol=80, hp=2, alive=true}
    }

    npcs = {
        {
            x=120, y=412, w=28, h=48,
            name="Mentor",
            lines={
                "Bem-vindo ao REINO DA ALIANCI.A.",
                "Aqui começa sua jornada rumo à prosperidade.",
                "Colete 5 moedas para liberar o portal."
            },
            talked=false
        }
    }

    portal = {x=1800, y=380, w=40, h=80, active=false}

    Player.reset()
end

function Level.update(dt)
    -- Mecânicas de movimento etc → estão no Player
    -- Aqui vai a lógica da fase:

    -- Verificar coleta
    for _,c in ipairs(coins) do
        if not c.collected then
            if Player.x < c.x+c.w and Player.x+Player.w > c.x
            and Player.y < c.y+c.h and Player.y+Player.h > c.y then
                c.collected = true
                Player.coins = Player.coins + 1
            end
        end
    end

    -- Libera portal se coletou tudo
    portal.active = (Player.coins >= 5)
end

function Level.draw()
    love.graphics.setColor(0.2,0.6,1)
    love.graphics.rectangle("fill",0,0,2000,540)

    love.graphics.setColor(0.3,0.3,0.3)
    for _,p in ipairs(platforms) do
        love.graphics.rectangle("fill", p.x,p.y,p.w,p.h)
    end

    for _,c in ipairs(coins) do
        if not c.collected then
            love.graphics.setColor(1,0.85,0.2)
            love.graphics.circle("fill", c.x+8, c.y+8, 8)
        end
    end

    love.graphics.setColor(0.4,0.2,0.9)
    if portal.active then
        love.graphics.rectangle("fill", portal.x, portal.y, portal.w, portal.h)
    end

    -- NPC
    for _,n in ipairs(npcs) do
        love.graphics.setColor(0.2,0.9,0.4)
        love.graphics.rectangle("fill", n.x,n.y,n.w,n.h)
        love.graphics.setColor(1,1,1)
        love.graphics.print("E", n.x+8,n.y-20)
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
            LevelManager.loadLevel(2)
        end
    end
end

return Level
