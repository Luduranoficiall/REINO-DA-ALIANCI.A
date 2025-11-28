local Game = require("src.game")
local Save = require("src.save")

local MainMenu = {}

MainMenu.options = {"NOVO JOGO", "CONTINUAR", "DIFICULDADE", "SAIR"}
MainMenu.selected = 1

function MainMenu.load()
    MainMenu.selected = 1
end

function MainMenu.update(dt)
end

function MainMenu.draw()
    love.graphics.setColor(0,0,0,0.8)
    love.graphics.rectangle("fill", 0,0,1280,720)

    love.graphics.setColor(0,0.8,1)
    love.graphics.printf("REINO DA ALIANCI.A — EDIÇÃO SUPREMA", 0,100,1280,"center")

    for i,opt in ipairs(MainMenu.options) do
        if i == MainMenu.selected then
            love.graphics.setColor(1,1,1)
        else
            love.graphics.setColor(0.7,0.7,0.7)
        end

        love.graphics.printf(opt, 0,180 + i*40,1280,"center")
    end
end

function MainMenu.keypressed(key)
    if key == "down" then
        MainMenu.selected = MainMenu.selected % #MainMenu.options + 1

    elseif key == "up" then
        MainMenu.selected = (MainMenu.selected - 2) % #MainMenu.options + 1

    elseif key == "return" then
        local choice = MainMenu.options[MainMenu.selected]

        if choice == "NOVO JOGO" then
            Game.loadWorld(1)
            Game.state = "game"

        elseif choice == "CONTINUAR" then
            local data = Save.load()
            if data then
                Game.loadWorld(data.world)
                Game.state = "game"
            end

        elseif choice == "DIFICULDADE" then
            Game.state = "difficulty_menu"

        elseif choice == "SAIR" then
            love.event.quit()
        end
    end
end

return MainMenu
