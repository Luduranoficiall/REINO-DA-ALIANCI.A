local Game = require("src.game")
local MainMenu = require("src.menus.main_menu")

function love.load()
    love.window.setTitle("REINO DA ALIANCI.A — EDIÇÃO SUPREMA")
    Game.load()
    MainMenu.load()
end

function love.update(dt)
    if Game.state == "menu" then
        MainMenu.update(dt)
    elseif Game.state == "game" then
        Game.update(dt)
    elseif Game.state == "pause" then
        -- pause logic
    elseif Game.state == "win" then
        -- victory logic
    end
end

function love.draw()
    if Game.state == "menu" then
        MainMenu.draw()
    elseif Game.state == "game" then
        Game.draw()
    end
end

function love.keypressed(key)
    if Game.state == "menu" then
        MainMenu.keypressed(key)
    elseif Game.state == "game" then
        Game.keypressed(key)
    end
end
