local Player = require("src.player")
local Dialog = require("src.dialog")
local LevelManager = require("src.level_manager")

local Level = {}

local boss = {}
local bullets = {}
local timer = 0

local phase = 1
local floor = {x=0,y=460,w=1800,h=80}

local beat = false

function Level.load()
    Player.reset()

    boss = {
        x = 900, y = 200,
        w = 120, h = 120,
        hp = 30
    }

    bullets = {}
    timer = 0
    phase = 1
    beat = false
end

function shoot(speed)
    table.insert(bullets, {
        x = boss.x + boss.w/2,
        y = boss.y + boss.h,
        w = 12, h = 12,
        vy = speed
    })
end

function Level.update(dt)
    timer = timer + dt

    -- fases do boss
    if boss.hp > 20 then
        phase = 1
        if timer > 1.2 then
            shoot(140)
            timer = 0
        end
    elseif boss.hp > 10 then
        phase = 2
        if timer > 0.6 then
            shoot(180)
            shoot(260)
            timer = 0
        end
    else
        phase = 3
        if timer > 0.4 then
            shoot(200)
            shoot(260)
            shoot(320)
            timer = 0
        end
        -- boss pula
        boss.y = 200 + math.sin(love.timer.getTime()*5)*50
    end

    -- mover tiros
    for _,b in ipairs(bullets) do
        b.y = b.y + b.vy * dt
        if Player.x < b.x+b.w and Player.x+Player.w > b.x
        and Player.y < b.y+b.h and Player.y+Player.h > b.y then
            Player.hp = Player.hp - 1
            b.y = 9999
        end
    end

    -- player ataque no boss (pular em cima)
    if Player.y+Player.h >= boss.y and Player.y <= boss.y+boss.h
    and Player.x+Player.w > boss.x and Player.x < boss.x+boss.w
    and Player.vy > 0 then
        boss.hp = boss.hp - 1
        Player.vy = -300
    end

    -- boss derrotado
    if boss.hp <= 0 and not beat then
        beat = true
    end
end

function Level.draw()
    love.graphics.setColor(0.05,0,0.05)
    love.graphics.rectangle("fill",0,0,1800,540)

    love.graphics.setColor(0.3,0.3,0.4)
    love.graphics.rectangle("fill", floor.x,floor.y,floor.w,floor.h)

    -- boss
    if boss.hp > 0 then
        love.graphics.setColor(0.8,0,0.6)
        love.graphics.rectangle("fill",boss.x,boss.y,boss.w,boss.h)
        love.graphics.print("HP:" .. boss.hp, boss.x, boss.y-20)
    end

    -- tiros
    love.graphics.setColor(1,0.3,0.3)
    for _,b in ipairs(bullets) do
        love.graphics.rectangle("fill",b.x,b.y,b.w,b.h)
    end

    -- FIM DO JOGO
    if beat then
        love.graphics.setColor(1,1,1)
        love.graphics.printf("VOCÊ ZEROU O JOGO!\n\nREINO DA ALIANCI.A\n\nCriado por Humberto Duran\nE Inteligência Extraordinária",0,100,960,"center")
        love.graphics.printf("Pressione ENTER para voltar ao menu",0,300,960,"center")
    end
end

function Level.keypressed(key)
    if beat and key=="return" then
        LevelManager.loadLevel(1)
    end
end

return Level
