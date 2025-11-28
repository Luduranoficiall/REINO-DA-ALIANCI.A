local Player = require("src.player")
local Difficulty = require("src.difficulty")
local Camera = require("src.camera")
local Save = require("src.save")

local Game = {}

Game.state = "menu"
Game.currentWorld = 1
Game.maxWorlds = 10
Game.world = nil

function Game.load()
    Game.loadWorld(1)
end

function Game.loadWorld(n)
    Game.currentWorld = n
    Game.world = require("src.worlds.world" .. n)
    Game.world.load()
    Player.reset()
end

function Game.update(dt)
    Player.update(dt)
    Game.world.update(dt)
    Camera.update(Player.x, Player.y)
end

function Game.draw()
    Camera.start()
    Game.world.draw()
    Player.draw()
    Camera.stop()
end

function Game.keypressed(key)
    Player.keypressed(key)
    Game.world.keypressed(key)
end

return Game
