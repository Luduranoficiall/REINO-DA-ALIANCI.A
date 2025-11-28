local Player = require("src.player")
local Dialog = require("src.dialog")
local LevelManager = require("src.level_manager")

local Level = {}

local platforms = {}
local moving = {}
local enemies = {}
local npcs = {}
local checkpoint = { active = false, reached = false }
local portal = { active = false }

local defeated = 0

function Level.load()
    -- PLATAFORMAS FIXAS
    platforms = {
        {x=0, y=460, w=2400, h=80},
        {x=300, y=400, w=200, h=20},
        {x=800, y=350, w=200, h=20},
    }

    -- PLATAFORMAS MÓVEIS
    moving = {
        {x=1200, y=300, w=200, h=20, dir=1, min=1200, max=1600, speed=120},
        {x=500, y=270, w=200, h=20, dir=1, min=450, max=900, speed=90}
    }

    -- INIMIGOS (Corruptos Voadoros)
    enemies = {}
    for i=1,5 do
        table.insert(enemies, {
            x = 500 + i*200,
            y = 200,
            w = 30, h = 30,
            vx = 60 * ((i%2==0) and 1 or -1),
            vy = 0,
            hp = 2,
            alive = true,
            floatY = 200 + (i*10)
        })
    end

    defeated = 0

    -- NPC
    npcs = {
        {
            x=150, y=410, w=28, h=48,
            name="Guardião da Montanha",
            lines={
                "Você chegou às Montanhas da Alvorada.",
                "Mas cuidado… os Corruptos começaram a despertar.",
                "Derrote 5 deles para seguir ao topo."
            },
            talked=false
        }
    }

    -- CHECKPOINT (meio da fase)
    checkpoint = { x=1300, y=420, w=40, h=40, active=true, reached=false }

    -- PORTAL
    portal = { x=2200, y=380, w=40, h=80, active=false }

    Player.reset()
end

function Level.update(dt)
    -- Atualizar plataformas móveis
    for _,m in ipairs(moving) do
        m.x = m.x + m.speed * m.dir * dt
        if m.x > m.max then m.dir = -1 end
        if m.x < m.min then m.dir = 1 end
    end

    -- IA dos inimigos voadores
    for _,e in ipairs(enemies) do
        if e.alive then
            e.x = e.x + e.vx * dt
            e.y = e.floatY + math.sin(love.timer.getTime()*2)*20

            -- choque com o player
            if Player.x < e.x+e.w and Player.x+Player.w > e.x
            and Player.y < e.y+e.h and Player.y+Player.h > e.y then
                -- dano
                Player.hp = Player.hp - 1
                if Player.hp <= 0 then
                    Level.respawn()
                end
            end
        end
    end

    -- Verificar mortos
    defeated = 0
    for _,e in ipairs(enemies) do
        if not e.alive then defeated = defeated + 1 end
    end

    -- Ativar portal
    portal.active = (defeated >= 5)

    -- Checkpoint
    if not checkpoint.reached then
        if Player.x < checkpoint.x+checkpoint.w and Player.x+Player.w > checkpoint.x
        and Player.y < checkpoint.y+checkpoint.h and Player.y+Player.h > checkpoint.y then
            checkpoint.reached = true
        end
    end
end

function Level.draw()
    -- Fundo da montanha
    love.graphics.setColor(0.2,0.25,0.4)
    love.graphics.rectangle("fill",0,0,2400,540)

    -- Plataformas fixas
    love.graphics.setColor(0.4,0.4,0.4)
    for _,p in ipairs(platforms) do
        love.graphics.rectangle("fill",p.x,p.y,p.w,p.h)
    end

    -- Móveis
    love.graphics.setColor(0.6,0.5,0.3)
    for _,m in ipairs(moving) do
        love.graphics.rectangle("fill",m.x,m.y,m.w,m.h)
    end

    -- NPCs
    for _,n in ipairs(npcs) do
        love.graphics.setColor(0.2,0.9,0.4)
        love.graphics.rectangle("fill", n.x, n.y, n.w, n.h)
        love.graphics.print("E", n.x+8, n.y-20)
    end

    -- Inimigos
    for _,e in ipairs(enemies) do
        if e.alive then
            love.graphics.setColor(0.8,0.1,0.1)
            love.graphics.rectangle("fill",e.x,e.y,e.w,e.h)
        end
    end

    -- Checkpoint
    if not checkpoint.reached then
        love.graphics.setColor(0,0.8,1)
    else
        love.graphics.setColor(0,1,0.4)
    end

    love.graphics.rectangle("fill", checkpoint.x, checkpoint.y, checkpoint.w, checkpoint.h)

    -- Portal
    if portal.active then
        love.graphics.setColor(0.4,0.2,0.9)
        love.graphics.rectangle("fill", portal.x, portal.y, portal.w, portal.h)
    end
end

function Level.keypressed(key)
    -- NPC
    for _,n in ipairs(npcs) do
        if key=="e" and not n.talked 
        and math.abs(Player.x - n.x) < 80 then
            Dialog.start(n.name, n.lines)
            n.talked = true
        end
    end

    -- Portal
    if key=="up" or key=="w" or key=="space" then
        if portal.active 
        and Player.x+Player.w > portal.x 
        and Player.x < portal.x+portal.w then
            LevelManager.loadLevel(4)
        end
    end
end

function Level.respawn()
    if checkpoint.reached then
        Player.x = checkpoint.x
        Player.y = checkpoint.y - 50
        Player.hp = Player.maxHp
    else
        Player.reset()
    end
end

return Level
