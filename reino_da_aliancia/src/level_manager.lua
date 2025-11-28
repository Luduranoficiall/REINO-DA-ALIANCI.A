local LevelManager = {}

local levels = {}
local currentLevel = 1

local Player = require("src.player")
local Game = nil

function LevelManager.load()
    Game = require("src.game")

    levels[1] = require("levels.level1")
    levels[2] = require("levels.level2")
    levels[3] = require("levels.level3")
end

function LevelManager.loadLevel(n)
    currentLevel = n
    levels[n].load()
    Player.reset()
end

function LevelManager.update(dt)
    levels[currentLevel].update(dt)
end

function LevelManager.draw()
    levels[currentLevel].draw()
end

function LevelManager.keypressed(key)
    levels[currentLevel].keypressed(key)
end

return LevelManager
