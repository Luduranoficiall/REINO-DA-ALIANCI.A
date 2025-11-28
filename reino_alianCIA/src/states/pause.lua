local State = require("src.engine.state")

local Pause = {
    options = {"RETOMAR", "MENU PRINCIPAL"},
    selected = 1
}

function Pause.load()
    Pause.selected = 1
end

function Pause.update(dt)
end

function Pause.draw()
    love.graphics.setColor(0,0,0,0.6)
    love.graphics.rectangle("fill",0,0,1280,720)

    love.graphics.setColor(1,1,1)
    love.graphics.printf("PAUSADO",0,200,1280,"center")

    for i,opt in ipairs(Pause.options) do
        if i == Pause.selected then
            love.graphics.setColor(0.3,0.7,1)
        else
            love.graphics.setColor(1,1,1)
        end
        love.graphics.printf(opt, 0, 300 + i*40, 1280, "center")
    end
end

function Pause.keypressed(key)
    if key == "down" then
        Pause.selected = Pause.selected % #Pause.options + 1
    elseif key == "up" then
        Pause.selected = (Pause.selected - 2) % #Pause.options + 1
    elseif key == "return" then
        local opt = Pause.options[Pause.selected]

        if opt == "RETOMAR" then
            State.switch("gameplay")
        elseif opt == "MENU PRINCIPAL" then
            State.switch("menu")
        end
    end
end

return Pause
