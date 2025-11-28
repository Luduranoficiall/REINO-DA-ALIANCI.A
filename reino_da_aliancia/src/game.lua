local Game = {}

local Menu = require("src.menu")
local Player = require("src.player")
local LevelManager = require("src.level_manager")
local Dialog = require("src.dialog")
local Save = require("src.save")

Game.state = "menu" -- menu, playing, dialog, paused, gameover, victory

function Game.load()
    Save.load()
    Menu.load()
    LevelManager.load()
end

function Game.update(dt)
    if Game.state == "menu" then
        Menu.update(dt)

    elseif Game.state == "playing" then
        Player.update(dt)
        LevelManager.update(dt)

    elseif Game.state == "dialog" then
        Dialog.update(dt)

    elseif Game.state == "paused" then
        -- Nada

    elseif Game.state == "victory" or Game.state == "gameover" then
        -- Nada
    end
end

function Game.draw()
    if Game.state == "menu" then
        Menu.draw()

    elseif Game.state == "playing" then
        LevelManager.draw()
        Player.draw()

    elseif Game.state == "dialog" then
        LevelManager.draw()
        Player.draw()
        Dialog.draw()

    elseif Game.state == "victory" then
        love.graphics.printf("VITÓRIA!\nPressione ENTER", 0, 200, 960, "center")

    elseif Game.state == "gameover" then
        love.graphics.printf("GAME OVER!\nPressione R", 0, 200, 960, "center")
    end
end

function Game.keypressed(key)
    if Game.state == "menu" then
        Menu.keypressed(key)

    elseif Game.state == "playing" then
        Player.keypressed(key)
        LevelManager.keypressed(key)

    elseif Game.state == "dialog" then
        Dialog.keypressed(key)

    elseif Game.state == "victory" and key == "return" then
        LevelManager.loadLevel(1)
        Game.state = "menu"

    elseif Game.state == "gameover" and key == "r" then
        LevelManager.loadLevel(1)
        Game.state = "menu"
    end
end

return Game
