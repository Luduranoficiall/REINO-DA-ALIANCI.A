local Player = require("src.player")
local Dialog = require("src.dialog")
local LevelManager = require("src.level_manager")

local Level = {}

local platforms = {}
local pillars = {}
local npcs = {}
local enemies = {}

local portal = { active = false }
local activatedPillars = 0

function Level.load()
    -- fundo de cidade brilhante
    platforms = {
        {x=0, y=460, w=2600, h=80},
        {x=300, y=380, w=200, h=20},
        {x=650, y=340, w=200, h=20},
        {x=1100, y=300, w=200, h=20},
        {x=1600, y=340, w=200, h=20},
    }

    -- pilares (três)
    pillars = {
        {x=450, y=360, w=30, h=60, activated=false},
        {x=1050, y=260, w=30, h=60, activated=false},
        {x=1750, y=320, w=30, h=60, activated=false}
    }

    -- inimigos "Sentinelas"
    enemies = {}
    for i=1,6 do
        table.insert(enemies, {
            x = 400 + i*250,
            y = 380,
            w = 28, h = 36,
            vx = ((i%2==0) and 60 or -60),
            hp = 3,
            alive = true
        })
    end

    -- NPC
    npcs = {
        {
            x=120, y=410, w=28,h=48,
            name="Anciã da Cidade",
            lines={
                "Bem vindo à Cidade de Cristal Azul.",
                "Para abrir o caminho à Torre do Infinito...",
                "Você precisa ativar os 3 pilares de energia.",
                "Eles se espalham pela cidade. Acenda-os com [E]."
            },
            talked=false
        }
    }

    portal = { x=2400, y=380, w=40, h=80, active=false }

    activatedPillars = 0
    Player.reset()
end

function Level.update(dt)
    -- mover inimigos
    for _,e in ipairs(enemies) do
        if e.alive then
            e.x = e.x + e.vx * dt
            if e.x < 200 or e.x > 2300 then
                e.vx = -e.vx
            end

            -- colisão com player
            if Player.x < e.x+e.w and Player.x+Player.w > e.x
            and Player.y < e.y+e.h and Player.y+Player.h > e.y then
                Player.hp = Player.hp - 1
                if Player.hp <= 0 then Player.reset() end
            end
        end
    end

    -- ativar portal
    if activatedPillars == 3 then
        portal.active = true
    end
end

function Level.draw()
    -- fundo azul cristal
    love.graphics.setColor(0.1,0.2,0.5)
    love.graphics.rectangle("fill",0,0,2600,540)

    -- plataformas
    love.graphics.setColor(0.4,0.4,0.4)
    for _,p in ipairs(platforms) do
        love.graphics.rectangle("fill",p.x,p.y,p.w,p.h)
    end

    -- pilares
    for _,pl in ipairs(pillars) do
        if pl.activated then
            love.graphics.setColor(0,1,1)
        else
            love.graphics.setColor(0.1,0.6,0.8)
        end
        love.graphics.rectangle("fill",pl.x,pl.y,pl.w,pl.h)
    end

    -- inimigos
    for _,e in ipairs(enemies) do
        if e.alive then
            love.graphics.setColor(0.7,0.1,0.8)
            love.graphics.rectangle("fill",e.x,e.y,e.w,e.h)
        end
    end

    -- NPC
    for _,n in ipairs(npcs) do
        love.graphics.setColor(0.2,0.9,0.4)
        love.graphics.rectangle("fill",n.x,n.y,n.w,n.h)
        love.graphics.print("E",n.x+8,n.y-20)
    end

    -- portal
    if portal.active then
        love.graphics.setColor(0.4,0.2,0.9)
        love.graphics.rectangle("fill", portal.x, portal.y, portal.w, portal.h)
    end
end

function Level.keypressed(key)
    -- ativar pilares
    if key=="e" then
        for _,pl in ipairs(pillars) do
            if not pl.activated then
                if Player.x+Player.w > pl.x and Player.x < pl.x+pl.w
                and Player.y+Player.h > pl.y and Player.y < pl.y+pl.h then
                    pl.activated = true
                    activatedPillars = activatedPillars + 1
                end
            end
        end
    end

    -- NPC
    for _,n in ipairs(npcs) do
        if key=="e" and not n.talked
        and math.abs(Player.x - n.x) < 80 then
            Dialog.start(n.name,n.lines)
            n.talked = true
        end
    end

    -- portal
    if key=="w" or key=="up" or key=="space" then
        if portal.active
        and Player.x+Player.w > portal.x
        and Player.x < portal.x+portal.w then
            LevelManager.loadLevel(5)
        end
    end
end

return Level
