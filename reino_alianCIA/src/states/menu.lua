local State = require("src.engine.state")

local Menu = {
    options = {"JOGAR", "CONTINUAR", "DIFICULDADE", "SAIR"},
    selected = 1
}

function Menu.load()
    Menu.selected = 1
end

function Menu.update(dt)
end

function Menu.draw()
    love.graphics.setColor(0,0,0,0.8)
    love.graphics.rectangle("fill",0,0,1280,720)

    love.graphics.setColor(1,1,1)
    love.graphics.printf("REINO DA ALIANCI.A – Edição Suprema", 0, 120, 1280, "center")

    for i,opt in ipairs(Menu.options) do
        if i == Menu.selected then
            love.graphics.setColor(0.3,0.7,1)
        else
            love.graphics.setColor(1,1,1)
        end
        love.graphics.printf(opt, 0, 240 + i * 40, 1280, "center")
    end
end

function Menu.keypressed(key)
    if key == "down" then
        Menu.selected = Menu.selected % #Menu.options + 1
    elseif key == "up" then
        Menu.selected = (Menu.selected - 2) % #Menu.options + 1
    elseif key == "return" then
        local opt = Menu.options[Menu.selected]

        if opt == "JOGAR" then
            State.switch("gameplay")
        elseif opt == "CONTINUAR" then
            State.switch("gameplay", true)
        elseif opt == "DIFICULDADE" then
            print("Futuro menu de dificuldade")
        elseif opt == "SAIR" then
            love.event.quit()
        end
    end
end

return Menu
