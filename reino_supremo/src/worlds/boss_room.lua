-- Boss Final: Persona Sombria
local Player = require("src.player")
local Game = require("src.game")
local boss = {}
boss.phase = 1
boss.hp = 10
function boss.load()
    boss.phase = 1
    boss.hp = 10
end
function boss.update(dt)
    -- Lógica de boss por fase
end
function boss.draw()
    love.graphics.setColor(0.1,0,0.2)
    love.graphics.rectangle("fill",0,0,3000,720)
    love.graphics.setColor(1,0,0)
    love.graphics.print("Boss Final: Persona Sombria - Fase "..boss.phase,20,20)
    love.graphics.print("HP: "..boss.hp,20,60)
end
function boss.keypressed(key)
    if key=="space" then
        boss.hp = boss.hp - 1
        if boss.hp <= 0 then
            if boss.phase < 3 then
                boss.phase = boss.phase + 1
                boss.hp = 10
            else
                Game.state = "win"
            end
        end
    end
end
return boss
