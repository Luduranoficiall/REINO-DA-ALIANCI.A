local Game = require("src.game")

local Pause = {}

Pause.options = {"RETORNAR", "MENU PRINCIPAL"}
Pause.selected = 1

function Pause.draw()
    love.graphics.setColor(0,0,0,0.7)
    love.graphics.rectangle("fill",0,0,1280,720)

    for i,opt in ipairs(Pause.options) do
        if i == Pause.selected then
            love.graphics.setColor(1,1,1)
        else
            love.graphics.setColor(0.7,0.7,0.7)
        end
        love.graphics.printf(opt,0,200 + i*40,1280,"center")
    end
end

function Pause.keypressed(key)
    if key == "down" then
        Pause.selected = Pause.selected % #Pause.options + 1

    elseif key == "up" then
        Pause.selected = (Pause.selected - 2) % #Pause.options + 1

    elseif key == "return" then
        local opt = Pause.options[Pause.selected]

        if opt == "RETORNAR" then
            Game.state = "game"
        elseif opt == "MENU PRINCIPAL" then
            Game.state = "menu"
        end
    end
end

return Pause
